// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class SPt extends S {
  SPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'minimo (video)';

  @override
  String get madeByKhlebobul => 'por khlebobul';

  @override
  String get skip => 'pular';

  @override
  String get next => 'próximo';

  @override
  String get getStarted => 'começar';

  @override
  String get onboardingPickTitle => 'escolha vídeos';

  @override
  String get onboardingPickDescription =>
      'escolha um ou vários vídeos. o minimo trabalha com arquivos locais e mantém os originais intactos';

  @override
  String get onboardingQualityTitle => 'escolha o que mudar';

  @override
  String get onboardingQualityDescription =>
      'escolha uma predefinição de qualidade ou ajuste manualmente a resolução e o áudio';

  @override
  String get onboardingSaveTitle => 'privado por padrão';

  @override
  String get onboardingSaveDescription =>
      'a compressão acontece no seu dispositivo. os vídeos não são enviados para nenhum lugar; salve a cópia menor quando gostar do resultado';

  @override
  String get todo => 'EM BREVE';

  @override
  String get about => 'sobre';

  @override
  String get aboutStory =>
      'minimo (video) nasceu de uma frustração simples.\n\neste projeto oferece a todos uma maneira prática e gratuita de comprimir vídeos diretamente no celular, economizar espaço e guardar os momentos importantes.';

  @override
  String get howCompressionWorksTitle => 'como o vídeo fica menor';

  @override
  String get howCompressionWorksBody =>
      'o minimo cria uma nova cópia do seu vídeo e a armazena de forma mais eficiente. ele pode reduzir a taxa de bits, diminuir a resolução ou remover o áudio se você escolher.\n\numa taxa de bits menor preserva menos pequenos detalhes difíceis de perceber. uma resolução menor significa menos pixels em cada quadro. ambos reduzem o tamanho do arquivo.\n\no vídeo original fica intacto e a compressão acontece no seu dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (video) tem código aberto. explore o código, acompanhe o projeto ou entre em contato';

  @override
  String get rateTheApp => 'avaliar o app';

  @override
  String get shareWithFriends => 'compartilhar com amigos';

  @override
  String get reportBug => 'relatar um erro';

  @override
  String get bugReportBody =>
      'Descreva o que aconteceu e como reproduzir o erro.';

  @override
  String shareAppText(String url) {
    return 'experimente minimo (video), um app simples para diminuir vídeos no celular: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novidades da versão $version';
  }

  @override
  String get changelogSubtitle =>
      'mudanças de atualizações que você ainda não viu';

  @override
  String get changelogDone => 'entendi';

  @override
  String get projectWebsite => 'site do projeto';

  @override
  String get githubRepository => 'repositório no github';

  @override
  String get githubStarPrompt => 'Apoie o minimo com uma estrela no GitHub';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'meu site';

  @override
  String get myOtherApps => 'meus outros apps';

  @override
  String get emailCopied => 'e-mail copiado';

  @override
  String get settings => 'configurações';

  @override
  String get statistics => 'estatísticas';

  @override
  String get videosCompressedStat => 'vídeos comprimidos';

  @override
  String get spaceSavedStat => 'espaço economizado';

  @override
  String shareStatisticsText(int count, String size, String url) {
    return 'Meus resultados com minimo (video) 🎬\nVídeos comprimidos: $count\nEspaço economizado: $size\n\nExperimente minimo e libere espaço no celular: $url';
  }

  @override
  String get failedToShareStatistics =>
      'não foi possível compartilhar as estatísticas. tente novamente';

  @override
  String get statisticsSinceVersion =>
      'as estatísticas podem estar incompletas: são armazenadas localmente e coletadas apenas desde a versão 1.0.8.';

  @override
  String addPrefix(String prefix) {
    return 'adicionar o prefixo \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'adiciona \"$prefix\" antes do nome original. ao desativar, mantém o nome original';
  }

  @override
  String get showOverheatWarning => 'mostrar aviso de superaquecimento';

  @override
  String get showOverheatWarningDescription =>
      'mostra um pequeno aviso durante a compressão quando o dispositivo pode ficar mais lento';

  @override
  String get saveVideosToAlbum => 'salvar vídeos em um álbum';

  @override
  String saveVideosToAlbumDescription(String album) {
    return 'adiciona automaticamente os vídeos comprimidos ao álbum $album';
  }

  @override
  String get saveOptionsTitle => 'como salvar';

  @override
  String get saveAsNew => 'salvar como novo';

  @override
  String get saveAsNewDescription =>
      'manter o original e salvar um novo vídeo na galeria';

  @override
  String get saveBesideOriginal => 'salvar ao lado do original';

  @override
  String get saveBesideOriginalDescription =>
      'manter o original e copiar a data e os metadados dele';

  @override
  String get replaceOriginal => 'substituir o original';

  @override
  String get replaceOriginalDescription =>
      'copia a data da gravação e os metadados quando possível. O Fotos pedirá confirmação antes de apagar o original';

  @override
  String get preventScreenSleep => 'manter a tela ligada';

  @override
  String get preventScreenSleepDescription =>
      'impede que a tela desligue enquanto os vídeos são carregados ou comprimidos';

  @override
  String get clearCache => 'limpar cache';

  @override
  String get clearCacheDescription =>
      'remove arquivos temporários do app. os vídeos salvos na galeria permanecem intactos';

  @override
  String get holdToClearCache =>
      'mantenha o botão pressionado para limpar o cache';

  @override
  String get cacheCleared => 'cache limpo';

  @override
  String get cacheClearFailed => 'não foi possível limpar o cache';

  @override
  String get language => 'idioma';

  @override
  String get languageDescription => 'escolha o idioma do app';

  @override
  String get darkTheme => 'tema escuro';

  @override
  String get darkThemeDescription => 'usar aparência escura';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'a compressão pode ficar mais lenta se o dispositivo esquentar';

  @override
  String get iosBackgroundCompressionWarning =>
      'mantenha o minimo aberto durante a compressão. se sair, o vídeo atual reiniciará quando você voltar';

  @override
  String get targetSize => 'tamanho alvo';

  @override
  String get perVideo => 'limite por vídeo';

  @override
  String skipWithinLimit(int count, int total) {
    return 'vamos pular $count de $total vídeos que já estão dentro do limite.';
  }

  @override
  String get allWithinLimit =>
      'todos os vídeos já estão dentro do limite. reduza o limite para compactá-los.';

  @override
  String get smallerTarget => 'escolha um tamanho menor';

  @override
  String get targetUnreachable =>
      'não foi possível atingir o limite. escolha um tamanho maior.';

  @override
  String get positiveTarget => 'insira um tamanho positivo';

  @override
  String get quality => 'qualidade';

  @override
  String get resolution => 'resolução';

  @override
  String get high => 'alta';

  @override
  String get good => 'boa';

  @override
  String get medium => 'média';

  @override
  String get low => 'baixa';

  @override
  String get small => 'pequeno';

  @override
  String get resolutionDescription =>
      'reduza as dimensões para economizar o máximo de espaço';

  @override
  String get videoBitrate => 'taxa de bits do vídeo';

  @override
  String get videoBitrateDescription =>
      'defina uma taxa de bits desejada ou deixe a qualidade escolhê-la';

  @override
  String get automatic => 'auto';

  @override
  String get frameRate => 'taxa de quadros';

  @override
  String get frameRateDescription =>
      'limita os quadros por segundo na saída; taxas menores da origem não são aumentadas';

  @override
  String get codec => 'codec';

  @override
  String get codecDescription =>
      'H.264 funciona em todo lugar; HEVC pode ser menor, mas pode voltar para H.264';

  @override
  String get audio => 'áudio';

  @override
  String get audioDescription =>
      'mantenha o áudio original ou remova-o para economizar mais espaço';

  @override
  String get stereo => 'estéreo';

  @override
  String get noAudio => 'sem áudio';

  @override
  String get original => 'original';

  @override
  String get compressed => 'comprimido';

  @override
  String get simpleOptions => 'simples';

  @override
  String get advancedOptions => 'avançado';

  @override
  String get balanced => 'equilibrado';

  @override
  String get qualityPresetDescription => 'preserva mais detalhes';

  @override
  String get balancedPresetDescription =>
      'arquivo menor com visual equilibrado';

  @override
  String get smallerPresetDescription => 'cria o menor arquivo';

  @override
  String get onDeviceOpenSource => 'no dispositivo • código aberto';

  @override
  String get keepsOriginalWhenSavingsLow =>
      'mantém o original se economizar menos de 10%';

  @override
  String get bitrateReducedDescription =>
      'a taxa de bits será reduzida para economizar espaço';

  @override
  String get resolutionReducedHdDescription =>
      'a resolução será reduzida para hd';

  @override
  String get resolutionReducedSdDescription =>
      'a resolução será reduzida para sd';

  @override
  String get better => 'melhor';

  @override
  String get smaller => 'menor';

  @override
  String get noSavingsHint =>
      'tente outro modo — este não vai diminuir o tamanho';

  @override
  String get compress => 'comprimir';

  @override
  String get compressing => 'comprimindo...';

  @override
  String get cancel => 'cancelar';

  @override
  String get holdToCancelCompression =>
      'mantenha o botão pressionado para cancelar a compressão';

  @override
  String get compressionCancelled => 'compressão cancelada';

  @override
  String get unsavedResultsTitle => 'vídeos não salvos';

  @override
  String get unsavedResultsMessage => 'sair sem salvar os vídeos comprimidos?';

  @override
  String get leaveWithoutSaving => 'sair sem salvar';

  @override
  String get stay => 'ficar';

  @override
  String get loadingExitTitle => 'os vídeos ainda estão carregando';

  @override
  String get loadingExitMessage =>
      'sair enquanto os vídeos selecionados ainda estão carregando?';

  @override
  String get leave => 'sair';

  @override
  String get estimatingTimeRemaining => 'calculando o tempo restante...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam cerca de $count segundos',
      one: 'falta cerca de 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam cerca de $count minutos',
      one: 'falta cerca de 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'da galeria';

  @override
  String get pickFromFiles => 'dos arquivos';

  @override
  String get loadingVideos => 'importando vídeos...';

  @override
  String get loadingManyVideosHint =>
      'baixar da nuvem ou copiar arquivos grandes pode demorar mais';

  @override
  String get keepHdrHint =>
      'Os vídeos HDR usam HEVC para manter o HDR quando possível. Caso contrário, são convertidos para SDR.';

  @override
  String get hdrToSdrHint =>
      'o vídeo HDR será convertido para SDR — as cores podem mudar um pouco';

  @override
  String get hdrToSdrLabel => 'HDR → SDR';

  @override
  String get failedToPickVideos => 'escolha um arquivo de vídeo';

  @override
  String get compressionComplete => 'compressão concluída';

  @override
  String get compressionCompleted => 'compressão concluída';

  @override
  String get compressionFailed => 'falha na compressão';

  @override
  String compressionSpaceRequired(String needed, String available) {
    return 'espaço insuficiente. são necessários cerca de $needed MB, com $available MB disponíveis.';
  }

  @override
  String get compressionUnsupported =>
      'formato de vídeo ou codec incompatível.';

  @override
  String get compressionUnreadable => 'não foi possível ler o vídeo.';

  @override
  String get compressionFailedDescription =>
      'não foi possível comprimir este vídeo. tente novamente ou escolha outro.';

  @override
  String get alreadyOptimized => 'já otimizado';

  @override
  String get alreadyOptimizedDescription =>
      'este vídeo já é pequeno. tente uma qualidade menor ou escolha outro.';

  @override
  String get tryAgain => 'tentar novamente';

  @override
  String youSavedSize(String size) {
    return 'você economizou $size';
  }

  @override
  String get share => 'compartilhar';

  @override
  String get shareOrSave => 'compartilhar ou salvar em…';

  @override
  String get compareVideos => 'comparar';

  @override
  String get originalVideo => 'antes';

  @override
  String get compressedVideo => 'depois';

  @override
  String get hevcFallbackNotice =>
      'HEVC não estava disponível, então o vídeo foi salvo como H.264';

  @override
  String get videoPreviewUnavailable => 'prévia indisponível';

  @override
  String get save => 'salvar';

  @override
  String get saved => 'salvo';

  @override
  String get holdToDeleteOriginals =>
      'mantenha o botão pressionado para excluir os originais';

  @override
  String get failedToShare =>
      'não foi possível compartilhar os vídeos. tente novamente';

  @override
  String savedVideosAndDeletedOriginals(int saved, int deleted) {
    return 'vídeos salvos: $saved; originais excluídos: $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'os vídeos foram salvos, mas alguns originais não puderam ser excluídos: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'os vídeos foram salvos com alguns problemas: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'alguns metadados da galeria não puderam ser copiados';

  @override
  String get originalDeletionFailed =>
      'alguns originais não puderam ser excluídos';

  @override
  String get waiting => 'aguardando';

  @override
  String get failed => 'falhou';

  @override
  String videoProgress(int current, int total) {
    return 'vídeo $current de $total';
  }

  @override
  String videosCompressed(int completed, int total) {
    return '$completed de $total vídeos comprimidos';
  }

  @override
  String saveVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'salvar $count vídeos',
      one: 'salvar 1 vídeo',
    );
    return '$_temp0';
  }

  @override
  String savedVideosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos salvos na galeria',
      one: '1 vídeo salvo na galeria',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave =>
      'não foi possível salvar os vídeos. tente novamente';

  @override
  String get photoAppPromptTitle => 'também comprime fotos?';

  @override
  String get photoAppDescription =>
      'reduza o tamanho das fotos direto no celular';
}
