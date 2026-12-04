package com.khlebobul.minimo_video

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.OpenableColumns
import android.provider.MediaStore
import android.media.MediaMetadataRetriever
import android.util.Log
import java.io.File
import java.util.concurrent.atomic.AtomicLong
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private lateinit var videosChannel: MethodChannel
    private lateinit var externalVideosChannel: MethodChannel
    private var pendingPickResult: MethodChannel.Result? = null
    @Volatile private var activePickId: Long? = null
    private var pickerIntentAfterPermission: Intent? = null
    private val pendingExternalUris = mutableListOf<Uri>()
    private val importedExternalVideos = linkedMapOf<Uri, Map<String, Any>>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "minimo_video/device_info"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getInfo" -> result.success(mapOf(
                    "osName" to "Android",
                    "osVersion" to Build.VERSION.RELEASE,
                    "model" to Build.MODEL
                ))
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "minimo_video/thermal"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "currentState" -> result.success(currentThermalState())
                else -> result.notImplemented()
            }
        }
        videosChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "minimo_video/videos"
        )
        videosChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "pickVideos" -> pickVideos(call.arguments, result)
                "cancelVideoPick" -> cancelVideoPick(result)
                "videoInfo" -> videoInfo(call.arguments as? String, result)
                "createThumbnail" -> createThumbnail(call.arguments as? String, result)
                else -> result.notImplemented()
            }
        }
        externalVideosChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "minimo_video/external_videos"
        )
        externalVideosChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "consumeExternalVideos" -> consumeExternalVideos(result)
                else -> result.notImplemented()
            }
        }
        importExternalIntent(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        importExternalIntent(intent)
    }

    private fun importExternalIntent(intent: Intent?) {
        val externalIntent = intent ?: return
        if (externalIntent.action !in setOf(Intent.ACTION_SEND, Intent.ACTION_SEND_MULTIPLE)) return
        val uris = buildList {
            if (externalIntent.action == Intent.ACTION_SEND) {
                (if (Build.VERSION.SDK_INT >= 33) externalIntent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java) else @Suppress("DEPRECATION") externalIntent.getParcelableExtra(Intent.EXTRA_STREAM))?.let(::add)
            } else {
                if (Build.VERSION.SDK_INT >= 33) externalIntent.getParcelableArrayListExtra(Intent.EXTRA_STREAM, Uri::class.java)?.let(::addAll)
                else @Suppress("DEPRECATION") externalIntent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM)?.let(::addAll)
                externalIntent.clipData?.let { clip -> for (index in 0 until clip.itemCount) add(clip.getItemAt(index).uri) }
            }
        }.distinct().filter(::isPotentialVideo).take(MAX_EXTERNAL_VIDEOS)
        if (uris.isEmpty()) return
        pendingExternalUris.addAll(uris.filterNot {
            it in pendingExternalUris || it in importedExternalVideos
        })
        externalVideosChannel.invokeMethod("externalVideosAvailable", null)
    }

    private fun isPotentialVideo(uri: Uri): Boolean =
        contentResolver.getType(uri)?.startsWith("image/") != true

    private fun consumeExternalVideos(result: MethodChannel.Result) {
        val uris = pendingExternalUris.toList()
        if (uris.isEmpty()) return result.success(null)
        Thread {
            val imported = mutableListOf<Pair<Uri, Map<String, Any>>>()
            val failed = mutableListOf<Uri>()
            uris.forEach { uri ->
                runCatching { copyPickedVideo(uri) }
                    .onSuccess { imported += uri to it }
                    .onFailure { failed += uri }
            }
            runOnUiThread {
                imported.forEach { (uri, video) ->
                    pendingExternalUris.remove(uri)
                    importedExternalVideos[uri] = video
                }
                if (failed.isNotEmpty()) {
                    result.error(
                        "external_import_incomplete",
                        "Imported ${imported.size} of ${uris.size} videos; ${failed.size} remain pending.",
                        mapOf(
                            "batchSize" to uris.size,
                            "importedCount" to imported.size,
                            "failedCount" to failed.size
                        )
                    )
                } else {
                    val videos = importedExternalVideos.values.toList()
                    importedExternalVideos.clear()
                    result.success(mapOf("preset" to "medium", "files" to videos))
                }
            }
        }.start()
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != PICK_VIDEOS_REQUEST) return

        val result = pendingPickResult ?: return
        val pickId = activePickId ?: return
        if (resultCode != RESULT_OK || data == null) {
            pendingPickResult = null
            activePickId = null
            result.success(emptyList<Map<String, Any>>())
            return
        }

        VideoImportService.register(pickId)
        try {
            val service = Intent(this, VideoImportService::class.java).setAction("start")
                .putExtra("token", pickId)
            if (Build.VERSION.SDK_INT >= 26) startForegroundService(service) else startService(service)
        } catch (error: Exception) {
            VideoImportService.unregister(pickId)
            pendingPickResult = null
            activePickId = null
            result.error("pick_failed", error.message, null)
            return
        }
        Thread {
            runCatching { readPickedVideos(data, pickId) }
                .onSuccess { videos ->
                    runOnUiThread {
                        val deliver = isImportActive(pickId)
                        finishImportService(pickId)
                        VideoImportService.unregister(pickId)
                        if (!deliver) videos.forEach { File(it["path"] as String).delete() }
                        if (activePickId != pickId) return@runOnUiThread
                        pendingPickResult = null
                        activePickId = null
                        result.success(if (deliver) videos else emptyList<Map<String, Any>>())
                    }
                }
                .onFailure { error ->
                    runOnUiThread {
                        val cancelled = !isImportActive(pickId)
                        finishImportService(pickId)
                        VideoImportService.unregister(pickId)
                        if (activePickId != pickId) return@runOnUiThread
                        pendingPickResult = null
                        activePickId = null
                        if (cancelled) result.success(emptyList<Map<String, Any>>())
                        else result.error("pick_failed", error.message, null)
                    }
                }
        }.start()
    }

    private fun currentThermalState(): String {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return "unknown"
        val powerManager = getSystemService(Context.POWER_SERVICE) as PowerManager
        return when (powerManager.currentThermalStatus) {
            PowerManager.THERMAL_STATUS_NONE -> "nominal"
            PowerManager.THERMAL_STATUS_LIGHT -> "fair"
            PowerManager.THERMAL_STATUS_MODERATE -> "fair"
            PowerManager.THERMAL_STATUS_SEVERE -> "serious"
            PowerManager.THERMAL_STATUS_CRITICAL -> "critical"
            PowerManager.THERMAL_STATUS_EMERGENCY -> "critical"
            PowerManager.THERMAL_STATUS_SHUTDOWN -> "critical"
            else -> "unknown"
        }
    }

    private fun videoInfo(path: String?, result: MethodChannel.Result) {
        if (path == null) {
            result.error("invalid_path", "video path is missing", null)
            return
        }
        runCatching {
            val retriever = MediaMetadataRetriever()
            try {
                retriever.setDataSource(path)
                retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull() ?: 0L
            } finally {
                retriever.release()
            }
        }.onSuccess { result.success(mapOf("durationMs" to it)) }
            .onFailure { result.error("video_info_failed", it.message, null) }
    }

    private fun createThumbnail(path: String?, result: MethodChannel.Result) {
        if (path == null) {
            result.error("invalid_path", "video path is missing", null)
            return
        }
        runCatching {
            val retriever = MediaMetadataRetriever()
            val frame = try {
                retriever.setDataSource(path)
                retriever.getFrameAtTime(0, MediaMetadataRetriever.OPTION_CLOSEST_SYNC)
                    ?: error("unable to decode video thumbnail")
            } finally {
                retriever.release()
            }
            val directory = File(cacheDir, "minimo_thumbnails").apply { mkdirs() }
            val output = File(directory, "thumbnail_${System.nanoTime()}.jpg")
            output.outputStream().use {
                frame.compress(android.graphics.Bitmap.CompressFormat.JPEG, 82, it)
            }
            frame.recycle()
            output.absolutePath
        }.onSuccess(result::success)
            .onFailure { result.error("thumbnail_failed", it.message, null) }
    }

    private fun pickVideos(arguments: Any?, result: MethodChannel.Result) {
        if (pendingPickResult != null) {
            result.error("pick_in_progress", "video picker is already open", null)
            return
        }

        pendingPickResult = result
        activePickId = nextPickId.incrementAndGet()
        val source = (arguments as? Map<*, *>)?.get("source") as? String ?: "gallery"
        val intent = if (source == "files") {
            openDocumentIntent()
        } else {
            galleryIntent()
        }
        val preferences = getPreferences(MODE_PRIVATE)
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED &&
            !preferences.getBoolean("import_notification_permission_requested", false)
        ) {
            preferences.edit().putBoolean("import_notification_permission_requested", true).apply()
            pickerIntentAfterPermission = intent
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), IMPORT_NOTIFICATION_REQUEST)
        } else {
            startActivityForResult(intent, PICK_VIDEOS_REQUEST)
        }
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != IMPORT_NOTIFICATION_REQUEST) return
        val intent = pickerIntentAfterPermission ?: return
        pickerIntentAfterPermission = null
        startActivityForResult(intent, PICK_VIDEOS_REQUEST)
    }

    override fun onDestroy() {
        activePickId?.let(::finishImportService)
        activePickId = null
        super.onDestroy()
    }

    private fun cancelVideoPick(result: MethodChannel.Result) {
        pickerIntentAfterPermission = null
        val cancelledResult = pendingPickResult
        activePickId?.let(::finishImportService)
        val wasPicking = activePickId != null
        pendingPickResult = null
        activePickId = null
        if (wasPicking) {
            finishActivity(PICK_VIDEOS_REQUEST)
        }
        cancelledResult?.success(emptyList<Map<String, Any>>())
        result.success(null)
    }

    private fun openDocumentIntent(): Intent {
        return Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "video/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
    }

    private fun galleryIntent(): Intent {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            return Intent(MediaStore.ACTION_PICK_IMAGES).apply {
                type = "video/*"
                putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, MediaStore.getPickImagesMaxLimit())
            }
        }
        return Intent(Intent.ACTION_GET_CONTENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "video/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
        }
    }

    private fun readPickedVideos(data: Intent, pickId: Long): List<Map<String, Any>> {
        val uris = mutableListOf<Uri>()
        data.clipData?.let { clip ->
            for (index in 0 until clip.itemCount) {
                uris.add(clip.getItemAt(index).uri)
            }
        }
        data.data?.let { uris.add(it) }
        Log.i(TAG, "Importing ${uris.size} videos sequentially")
        sendPickProgress(0, uris.size, pickId)
        val imported = mutableListOf<Map<String, Any>>()
        try {
            uris.forEachIndexed { index, uri ->
                check(isImportActive(pickId)) { "video import was cancelled" }
                imported += copyPickedVideo(uri) { isImportActive(pickId) }
                check(isImportActive(pickId)) { "video import was cancelled" }
                Log.i(TAG, "Imported ${index + 1}/${uris.size} videos")
                sendPickProgress(index + 1, uris.size, pickId)
            }
            return imported
        } catch (error: Exception) {
            imported.forEach { File(it["path"] as String).delete() }
            throw error
        }
    }

    private fun isImportActive(pickId: Long) = activePickId == pickId && VideoImportService.isRunning(pickId)

    private fun finishImportService(pickId: Long) {
        if (!VideoImportService.isRunning(pickId)) return
        startService(Intent(this, VideoImportService::class.java).setAction("finish").putExtra("token", pickId))
    }

    private fun sendPickProgress(processed: Int, total: Int, pickId: Long) = runOnUiThread {
        if (!isImportActive(pickId)) return@runOnUiThread
        startService(Intent(this, VideoImportService::class.java).setAction("update")
            .putExtra("token", pickId).putExtra("processed", processed).putExtra("total", total))
        videosChannel.invokeMethod(
            "pickProgress",
            mapOf("processed" to processed, "total" to total)
        )
    }

    private fun copyPickedVideo(uri: Uri, isActive: () -> Boolean = { true }): Map<String, Any> {
        val metadata = queryMetadata(uri)
        val name = sanitizeFileName(metadata.first)
        val outputFile = uniqueCacheFile(name)

        try {
            contentResolver.openInputStream(uri).use { input ->
                requireNotNull(input) { "unable to open selected video" }
                outputFile.outputStream().use { output ->
                    val buffer = ByteArray(1024 * 1024)
                    while (true) {
                        check(isActive()) { "video import was cancelled" }
                        val count = input.read(buffer)
                        if (count < 0) break
                        output.write(buffer, 0, count)
                    }
                }
            }
            check(isVideoFile(outputFile)) { "selected file is not a video" }
        } catch (error: Exception) {
            outputFile.delete()
            throw error
        }

        return mapOf(
            "path" to outputFile.absolutePath,
            "name" to name,
            "size" to outputFile.length(),
            "canDeleteOriginal" to false
        )
    }

    private fun isVideoFile(file: File): Boolean {
        val retriever = MediaMetadataRetriever()
        return try {
            retriever.setDataSource(file.absolutePath)
            retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_HAS_VIDEO) == "yes"
        } finally {
            retriever.release()
        }
    }

    private fun queryMetadata(uri: Uri): Pair<String, Long> {
        var name = "video.mp4"
        var size = 0L
        val cursor: Cursor? = contentResolver.query(uri, null, null, null, null)
        cursor?.use {
            val nameIndex = it.getColumnIndex(OpenableColumns.DISPLAY_NAME)
            val sizeIndex = it.getColumnIndex(OpenableColumns.SIZE)
            if (it.moveToFirst()) {
                if (nameIndex >= 0) name = it.getString(nameIndex) ?: name
                if (sizeIndex >= 0) size = it.getLong(sizeIndex)
            }
        }
        return name to size
    }

    private fun sanitizeFileName(name: String): String {
        val clean = name
            .replace(Regex("""[<>:"/\\|?*\u0000-\u001F]"""), "_")
            .trim()
        return clean.ifEmpty { "video.mp4" }
    }

    private fun uniqueCacheFile(name: String): File {
        val directory = File(cacheDir, "picked_videos").apply { mkdirs() }
        val baseName = name.substringBeforeLast('.', name)
        val extension = name.substringAfterLast('.', "mp4")
        var candidate = File(directory, "$baseName.$extension")
        var index = 2
        while (!candidate.createNewFile()) {
            candidate = File(directory, "${baseName}_$index.$extension")
            index++
        }
        return candidate
    }

    companion object {
        private const val TAG = "VideoPicker"
        private const val PICK_VIDEOS_REQUEST = 4207
        private const val IMPORT_NOTIFICATION_REQUEST = 4209
        private val nextPickId = AtomicLong()
        private const val MAX_EXTERNAL_VIDEOS = 20
    }
}
