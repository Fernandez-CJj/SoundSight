// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get feedbackTitle => 'Review SoundSight';

  @override
  String get feedbackYourReview => 'Your review';

  @override
  String get feedbackEntryDescription =>
      'Share your experience with SoundSight.';

  @override
  String get feedbackManageDescription =>
      'View, edit, or delete your public review.';

  @override
  String get feedbackIntroduction =>
      'How has your experience with SoundSight been? Your rating is required; a written comment is optional.';

  @override
  String get feedbackRequirements =>
      'Complete your assessment, one lesson level, and one performance before publishing a review. Your skill level will be saved with your first review.';

  @override
  String get feedbackRatingLabel => 'Overall experience';

  @override
  String feedbackRatingOption(int count) {
    return '$count out of 5 stars';
  }

  @override
  String get feedbackCommentLabel => 'Comment (optional)';

  @override
  String get feedbackCommentHint => 'What worked well? What could we improve?';

  @override
  String get feedbackAnonymous => 'Publish anonymously';

  @override
  String get feedbackAnonymousDescription =>
      'Hide your display name and profile photo. Your skill level remains visible.';

  @override
  String get feedbackPublicNotice =>
      'Publishing makes your rating, comment, display name, profile photo, and skill level public on the SoundSight website. Anonymous reviews hide your name and photo. You can edit or delete your review from Help Center.';

  @override
  String get feedbackRegistrationNotice =>
      'Giving feedback is optional. Reviews you choose to publish appear publicly on the SoundSight website with your display name, photo, and skill level. You can publish anonymously to hide your name and photo.';

  @override
  String get feedbackPublish => 'Publish review';

  @override
  String get feedbackUpdate => 'Update review';

  @override
  String get feedbackPublishing => 'Publishing your review...';

  @override
  String get feedbackPublished =>
      'Your review is published. Thank you for sharing your experience.';

  @override
  String get feedbackSelectRating => 'Choose a star rating before publishing.';

  @override
  String get feedbackLoadFailed =>
      'Your review could not be loaded. Check your connection and try again.';

  @override
  String get feedbackSaveFailed =>
      'Your review could not be published. Your entries are still here; please try again.';

  @override
  String get feedbackDeleteTitle => 'Delete review';

  @override
  String get feedbackDeleteDescription =>
      'Remove your review from SoundSight and its website? You can write another review later.';

  @override
  String get feedbackDeleted => 'Your review has been deleted.';

  @override
  String get feedbackDeleteFailed =>
      'Your review could not be deleted. Please try again.';

  @override
  String get feedbackRetry => 'Try again';

  @override
  String get feedbackInvitationTitle => 'Share your SoundSight experience';

  @override
  String get feedbackInvitationDescription =>
      'You have completed your assessment, a lesson level, and a performance. Would you like to write a public review? This is optional, and you can also review SoundSight anytime from Help Center.';

  @override
  String get feedbackNotNow => 'Not now';

  @override
  String get feedbackNeverAsk => 'Don\'t ask again';

  @override
  String get featureTourReplayBody =>
      'Open the Help Center, choose a feature, and follow its guide one step at a time.';

  @override
  String get featureTourSheetsAddBody =>
      'Tap the plus sign to add music. You can choose a file, take a photo, or pick a piano recording.';

  @override
  String get featureTourSheetsLibraryBody =>
      'Your music pages live here. The newest ones come first. Each card tells you the song name and when you added it.';

  @override
  String get featureTourSheetsEmptyBody =>
      'No music pages yet! Tap the plus sign to add your first song. You can watch this guide again from the side menu.';

  @override
  String get featureTourSheetsOpenTitle => 'Look inside your song';

  @override
  String get featureTourSheetsOpenBody =>
      'Tap Next to open this song. We will look at its music pages and see how to listen or play.';

  @override
  String get featureTourSheetsStatusTitle => 'Is your song ready?';

  @override
  String get featureTourSheetsStatusBody =>
      'This tells you if the app is still getting your song ready. Wait until it is done before you play.';

  @override
  String get featureTourUploadPdfBody =>
      'Pick a music file (PDF) from your phone. It can have up to 20 pages. Choose just one way to add each song.';

  @override
  String get featureTourUploadCaptureBody =>
      'Take a photo of each music page. You can add up to 20 photos. Let the app use your camera when your phone asks.';

  @override
  String get featureTourUploadRecordingTitle => 'Use a piano recording';

  @override
  String get featureTourUploadRecordingBody =>
      'Choose a sound or video recording of a piano. Keep it under five minutes. A quiet room helps the app hear the notes.';

  @override
  String get featureTourUploadTipsBody =>
      'Use good light and keep the page flat. Make sure every note is in the photo.';

  @override
  String get featureTourUploadPreviewTitle => 'Check what you picked';

  @override
  String get featureTourUploadPreviewBody =>
      'Your chosen files go here. Tap a page to make it bigger, or play your recording to check it. Swipe right to remove a file.';

  @override
  String get featureTourUploadPreviewEmpty =>
      'The music you pick will show up here.';

  @override
  String get featureTourUploadSaveTitle => 'Keep your song';

  @override
  String get featureTourUploadSaveBody =>
      'Tap Save Sheet or Save Audio and give your song a name. The app will get it ready. Find it later in My Music Sheets.';

  @override
  String get featureTourSearchBody =>
      'Type a song name to find music you want to learn.';

  @override
  String get featureTourQuickActionsBody =>
      'These buttons help you add music, find your songs, and see how you did.';

  @override
  String get featureTourCommunityBody =>
      'Find songs made by other people. Tap Play to listen, or tap a song to look inside. See all shows more songs.';

  @override
  String get featureTourMenuTitle => 'Open the side menu';

  @override
  String get featureTourMenuBody =>
      'Tap the three lines to find the other parts of the app. Tap Next and we will open it together.';

  @override
  String get featureTourNavigationTitle => 'Where do you want to go?';

  @override
  String get featureTourNavigationBody =>
      'Find your songs, lessons, and saved music here. Your picture at the top opens your own page.';

  @override
  String get featureTourPreferencesTitle => 'Make it yours';

  @override
  String get featureTourPreferencesBody =>
      'Choose English or Filipino. Pick light or dark colors. Try the ones you like!';

  @override
  String featureTourStepNumber(int current) {
    return 'Step $current';
  }

  @override
  String featureTourStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get publishedSortLabel => 'Sort by';

  @override
  String get publishedCompositionsLabel => 'Compositions';

  @override
  String publishedCompositionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compositions',
      one: '1 composition',
    );
    return '$_temp0';
  }

  @override
  String get publishedSortMostPlayed => 'Most played';

  @override
  String publishedPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays',
      one: '1 play',
    );
    return '$_temp0';
  }

  @override
  String get publishedUniquePlaysTooltip =>
      'Each listener is counted once per composition.';

  @override
  String get publishedSortNewest => 'Newest';

  @override
  String get drawerHome => 'Home';

  @override
  String get searchMusic => 'Search music';

  @override
  String get musicLibrary => 'Music Library';

  @override
  String get musicLibraryDescription => 'Browse pieces uploaded by SoundSight.';

  @override
  String get searchMusicHint => 'Search by title';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get signInToSearchMusic => 'Sign in to browse the music library.';

  @override
  String get musicLibraryLoadError => 'The music library could not be loaded.';

  @override
  String get noLibraryPieces => 'No music pieces available yet.';

  @override
  String get noMusicSearchResults => 'No music pieces match your search.';

  @override
  String get untitledPiece => 'Untitled piece';

  @override
  String get libraryPieceMissing => 'This music piece is no longer available.';

  @override
  String get libraryPracticeFilesMissing =>
      'This piece is missing files needed for that play mode.';

  @override
  String musicLibraryOpenPiece(String title) {
    return 'Open $title';
  }

  @override
  String get drawerMusicSheets => 'Music Sheets';

  @override
  String get drawerUploadSheet => 'Upload Sheet';

  @override
  String get drawerPractice => 'Practice';

  @override
  String get drawerPracticeResults => 'Practice Results';

  @override
  String get drawerMidi => 'MIDI';

  @override
  String get drawerFlyaway => 'Flyaway';

  @override
  String get drawerSavedSheets => 'Saved Compositions';

  @override
  String get drawerComposition => 'Composition';

  @override
  String get drawerPublishedCompositions => 'Published Compositions';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get filipino => 'Filipino';

  @override
  String get logout => 'Logout';

  @override
  String get logoutQuestion => 'Logout?';

  @override
  String get logoutConfirmation => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get languageSaveFailed =>
      'The language preference could not be saved.';

  @override
  String get pianoPlayer => 'Piano Player';

  @override
  String get notAssessed => 'Not assessed';

  @override
  String get beginner => 'Beginner';

  @override
  String get intermediate => 'Intermediate';

  @override
  String get advanced => 'Advanced';

  @override
  String get musicSheets => 'Music Sheets';

  @override
  String get addSheetTooltip => 'Add sheet';

  @override
  String get yourLibrary => 'Your library';

  @override
  String get libraryDescription =>
      'Open and manage your uploaded music sheets.';

  @override
  String get noMusicSheets => 'No music sheets yet';

  @override
  String get noMusicSheetsDescription =>
      'Upload images or a PDF to start building your music-sheet library.';

  @override
  String get addMusicSheet => 'Add Music Sheet';

  @override
  String get musicSheetsLoadError => 'Your music sheets could not be loaded.';

  @override
  String get musicSheetsLoadErrorHelp =>
      'Check your internet connection and try again.';

  @override
  String get signInForMusicSheets => 'Sign in to view your music sheets.';

  @override
  String get untitledSheet => 'Untitled Sheet';

  @override
  String pageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get pdf => 'PDF';

  @override
  String get images => 'Images';

  @override
  String addedDate(String date) {
    return 'Added $date';
  }

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get renameSheet => 'Rename sheet';

  @override
  String get sheetTitle => 'Sheet title';

  @override
  String get enterSheetTitle => 'Enter a title for this sheet.';

  @override
  String get save => 'Save';

  @override
  String get deleteSheetQuestion => 'Delete sheet?';

  @override
  String deleteSheetConfirmation(String title) {
    return '\"$title\" and all of its files will be permanently deleted.';
  }

  @override
  String get musicSheetRenamed => 'Music sheet renamed.';

  @override
  String get musicSheetRenameFailed => 'The music sheet could not be renamed.';

  @override
  String get waitForTranslationBeforeDelete =>
      'Wait for the music sheet to finish converting before deleting it.';

  @override
  String musicSheetDeleted(String title) {
    return '\"$title\" was deleted.';
  }

  @override
  String get musicSheetDeleteFailed => 'The music sheet could not be deleted.';

  @override
  String get play => 'Play';

  @override
  String get choosePlayMode => 'Choose play mode';

  @override
  String get sightReading => 'Sight Reading';

  @override
  String get synthesia => 'Synthesia';

  @override
  String get arPractice => 'AR Practice';

  @override
  String get translateBeforeAr =>
      'Convert the music sheet before starting AR Practice.';

  @override
  String get convertRecordingBeforeAr =>
      'Convert the recording before starting AR Practice.';

  @override
  String get translatedMidiMissing =>
      'The file needed for this practice mode is not ready.';

  @override
  String get openArFailed => 'Could not open AR Practice.';

  @override
  String get translateBeforeSynthesia =>
      'Convert the music sheet before starting Synthesia.';

  @override
  String get convertRecordingBeforeSynthesia =>
      'Convert the recording before starting Synthesia.';

  @override
  String get openSynthesiaFailed => 'Could not open Synthesia.';

  @override
  String get translateBeforeSightReading =>
      'Convert the music sheet before starting Sight Reading.';

  @override
  String get convertRecordingBeforeSightReading =>
      'Convert the recording before starting Sight Reading.';

  @override
  String get translatedPracticeFilesMissing =>
      'The files needed for this practice mode are not ready.';

  @override
  String get openSightReadingFailed => 'Could not open Sight Reading.';

  @override
  String get recognized => 'Converted';

  @override
  String get original => 'Original';

  @override
  String get recognizedPdfLoadFailed =>
      'The converted sheet could not be loaded. Showing the original sheet instead.';

  @override
  String get retry => 'Retry';

  @override
  String pageNumber(int number) {
    return 'Page $number';
  }

  @override
  String get musicSheetHasNoFiles =>
      'This music sheet does not contain any files.';

  @override
  String get fileLoadFailed => 'The file could not be loaded.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get translateSheetAgainQuestion => 'Convert this sheet again?';

  @override
  String get translateMusicSheetQuestion => 'Convert music sheet?';

  @override
  String retranslateDescription(String title) {
    return 'SoundSight will process \"$title\" again and replace its current converted version.';
  }

  @override
  String translateDescription(String title) {
    return 'SoundSight will turn \"$title\" into music you can play and practise with. This may take a few minutes.';
  }

  @override
  String get continueAction => 'Continue';

  @override
  String get translate => 'Convert';

  @override
  String get translatingMusicSheet => 'Converting music sheet';

  @override
  String get translationLoadingDescription =>
      'SoundSight is reading the notes. You can leave this screen. We will notify you when it finishes.';

  @override
  String get translationComplete => 'Conversion complete';

  @override
  String translationResult(int noteCount, int partCount) {
    String _temp0 = intl.Intl.pluralLogic(
      noteCount,
      locale: localeName,
      other: '$noteCount notes',
      one: '1 note',
    );
    String _temp1 = intl.Intl.pluralLogic(
      partCount,
      locale: localeName,
      other: '$partCount parts',
      one: '1 part',
    );
    return 'SoundSight found $_temp0 across $_temp1.';
  }

  @override
  String get done => 'Done';

  @override
  String get translationFailed => 'Conversion failed';

  @override
  String get close => 'Close';

  @override
  String get translationReady => 'Converted sheet ready';

  @override
  String translationSummary(int noteCount, int partCount) {
    String _temp0 = intl.Intl.pluralLogic(
      noteCount,
      locale: localeName,
      other: '$noteCount notes',
      one: '1 note',
    );
    String _temp1 = intl.Intl.pluralLogic(
      partCount,
      locale: localeName,
      other: '$partCount parts',
      one: '1 part',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String get translationFailedDescription =>
      'The sheet could not be converted. You can try again.';

  @override
  String get translationProcessingDescription =>
      'SoundSight is reading the notes.';

  @override
  String get translationStartDescription =>
      'Turn your sheet into music you can play and practise with in SoundSight.';

  @override
  String get reconvert => 'Convert Again';

  @override
  String get translationGenericError =>
      'The music sheet could not be converted.';

  @override
  String get translationTimedOut =>
      'Conversion took too long. Please try again.';

  @override
  String get translationConnectionError =>
      'SoundSight could not connect. Check your internet connection and try again.';

  @override
  String get translationRejected =>
      'SoundSight could not read this music sheet. Try using a clearer image or PDF.';

  @override
  String get translationSignInAgain =>
      'SoundSight could not confirm your sign-in. Please try again in a moment.';

  @override
  String get translationVerifyEmail =>
      'Verify your email before converting a music sheet.';

  @override
  String get translationInvalidResponse =>
      'Something went wrong while converting the music sheet. Please try again.';

  @override
  String get audioPreview => 'Audio preview';

  @override
  String get audioLoading => 'Loading audio...';

  @override
  String get audioPlaying => 'Playing converted music';

  @override
  String get audioPaused => 'Playback paused';

  @override
  String get audioIdle => 'Listen to the converted music sheet';

  @override
  String get pause => 'Pause';

  @override
  String get stop => 'Stop';

  @override
  String get audioPlaybackError => 'The audio preview could not be played.';

  @override
  String get addSheet => 'Add Sheet';

  @override
  String get deleteAllSelectedFilesTooltip => 'Delete all selected files';

  @override
  String get addYourSheetMusic => 'Add your sheet music';

  @override
  String get addSheetDescription =>
      'Add sheet music from a PDF, captured pages, or an MP3 or MP4 recording.';

  @override
  String get chooseOneMethod => 'Choose one method per sheet';

  @override
  String get sheetMethodLimits =>
      '1 PDF (20 MB, 20 pages), up to 20 photos (5 MB each), 1 MP3 (95 MB, 5 minutes), or 1 MP4 (150 MB, 5 minutes).';

  @override
  String get swipeToSwitchMethod =>
      'Swipe right to remove selected files before switching methods.';

  @override
  String get openingPdf => 'Opening PDF...';

  @override
  String get uploadPdf => 'Upload PDF';

  @override
  String get uploadPdfDescription => 'Choose 1 PDF, up to 20 MB and 20 pages.';

  @override
  String get capturePages => 'Capture Pages';

  @override
  String get capturePagesDescription => 'Capture up to 20 images, 5 MB each.';

  @override
  String get captureTips => 'Capture tips';

  @override
  String get captureTipsDescription => 'Get a clearer and more accurate result';

  @override
  String get captureTipLighting => 'Use good, even lighting.';

  @override
  String get captureTipFlat => 'Place the sheet music flat on a surface.';

  @override
  String get captureTipVisible =>
      'Keep the entire page visible, straight, and clear.';

  @override
  String get selectedFiles => 'Selected files';

  @override
  String get selectedFileInstructions =>
      'Tap to preview • Swipe right to remove';

  @override
  String selectedImageLimit(int count, int maximum) {
    return '$count / $maximum';
  }

  @override
  String get onePdf => '1 PDF';

  @override
  String selectedPdfMetadata(String size, String pages) {
    return 'PDF • $size • $pages';
  }

  @override
  String selectedImageMetadata(String size) {
    return 'Image • $size';
  }

  @override
  String get deleteAllFilesQuestion => 'Delete all files?';

  @override
  String deleteSelectedFilesConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all $count selected files',
      one: 'the selected file',
    );
    return 'This will remove $_temp0.';
  }

  @override
  String get deleteAll => 'Delete All';

  @override
  String get removeFileQuestion => 'Remove file?';

  @override
  String removeFileConfirmation(String fileName) {
    return 'Do you want to remove $fileName?';
  }

  @override
  String get remove => 'Remove';

  @override
  String get nameYourSheet => 'Name your sheet';

  @override
  String get upload => 'Upload';

  @override
  String get sheetSaved => 'Sheet saved';

  @override
  String get unableToSave => 'Unable to save';

  @override
  String sheetSavedDescription(String title) {
    return '\"$title\" was uploaded and saved successfully.';
  }

  @override
  String get sheetSaveFailedDescription =>
      'The sheet could not be saved. Check your connection and try again.';

  @override
  String get backToSelection => 'Back to selection';

  @override
  String get saveSheet => 'Save Sheet';

  @override
  String savingProgress(int percent) {
    return 'Saving $percent%';
  }

  @override
  String get signInBeforeSaving => 'You need to sign in before saving a sheet.';

  @override
  String get onlyOnePdf =>
      'Only one PDF can be uploaded. Delete the selected PDF before choosing another.';

  @override
  String get deleteImagesBeforePdf =>
      'Delete all captured images before uploading a PDF.';

  @override
  String get selectExactlyOnePdf => 'Select exactly one PDF.';

  @override
  String get onlyPdfFiles => 'Only PDF files can be uploaded.';

  @override
  String get pdfSizeLimit => 'The PDF must be 20 MB or smaller.';

  @override
  String get pdfHasNoPages => 'The PDF does not contain any pages.';

  @override
  String pdfPageLimit(int count, int maximum) {
    return 'This PDF has $count pages. The maximum is $maximum pages.';
  }

  @override
  String get pdfReadFailed =>
      'The PDF could not be read. Make sure it is a valid, unlocked PDF.';

  @override
  String get checkingSheetMusic => 'Checking sheet music...';

  @override
  String get checkingSheetMusicDescription =>
      'Looking for musical staves and notation before adding your sheet.';

  @override
  String checkingSheetPage(int page, int total) {
    return 'Checking page $page of $total';
  }

  @override
  String get sheetMusicNotDetectedTitle => 'Sheet music not detected';

  @override
  String get sheetMusicNotDetectedDescription =>
      'We could not find musical staves and notation in this file. Choose a score or take a clear photo with the full staff visible.';

  @override
  String get sheetMusicUncertainTitle => 'Please check this sheet';

  @override
  String get sheetMusicUncertainDescription =>
      'We could not confidently identify sheet music. The page may be blurry, incomplete, or use unusual notation. Choose a clearer sheet, or use it anyway if it contains music. Conversion may still fail.';

  @override
  String get useSheetAnyway => 'Use anyway';

  @override
  String get sheetMusicCheckFailed =>
      'The sheet music check could not finish. Please try again or choose another file.';

  @override
  String get sheetFileReadFailed =>
      'The selected file could not be opened. Please choose a readable PDF and try again.';

  @override
  String get sheetCaptureFailed =>
      'The photo could not be captured or read. Please try taking it again.';

  @override
  String get sheetCameraPermissionDenied =>
      'Camera access is needed to capture your sheet. Allow camera access in your device settings and try again.';

  @override
  String get emptySheetFile =>
      'This file is empty. Please choose a PDF or capture a page containing sheet music.';

  @override
  String get deletePdfBeforeCapture =>
      'Delete the selected PDF before capturing images.';

  @override
  String imageCountLimit(int maximum) {
    return 'You can only add up to $maximum images.';
  }

  @override
  String get capturedImageSizeLimit =>
      'The captured image is larger than 5 MB. Try capturing it again.';

  @override
  String get openProfile => 'Open profile';

  @override
  String homeGreeting(String username) {
    return 'Hello, $username';
  }

  @override
  String get homeEncouragement =>
      'Keep practicing. Great music starts with you.';

  @override
  String get startPractice => 'Start Practice';

  @override
  String get practiceBannerDescription =>
      'Build your musical skills, improve accuracy, and elevate your performance.';

  @override
  String get playerProgress => 'Player Progress';

  @override
  String get underAssessment => 'Under Assessment';

  @override
  String rankLabel(String rank) {
    return '$rank rank';
  }

  @override
  String levelLabel(int level) {
    return 'LEVEL $level';
  }

  @override
  String get experience => 'Experience';

  @override
  String xpNeeded(int count) {
    return '$count XP needed';
  }

  @override
  String get nextLevel => 'Next level';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get captureSheet => 'Capture Sheet';

  @override
  String get communityCompositions => 'Community Compositions';

  @override
  String get communityCompositionsDescription =>
      'Discover music shared by other users.';

  @override
  String get seeAll => 'See All';

  @override
  String get communityCompositionsLoadFailed =>
      'Community compositions could not be loaded.';

  @override
  String get noCommunityCompositions =>
      'No community compositions have been shared yet.';

  @override
  String communityPlaying(String title) {
    return 'Playing \"$title\".';
  }

  @override
  String get communityPlaybackStopped => 'Playback stopped.';

  @override
  String get communityNoPlaybackData =>
      'This version has no playback data. Republish it first.';

  @override
  String get communityPlaybackFailed =>
      'The published composition could not be played.';

  @override
  String get profile => 'Profile';

  @override
  String get achievements => 'Achievements';

  @override
  String get achievementsLoadError =>
      'Some badges could not be loaded. Reopen Profile to try again.';

  @override
  String get viewAchievementDetails => 'View details';

  @override
  String get achievementDetails => 'Badge details';

  @override
  String achievementProgress(int earned, int total) {
    return '$earned of $total badges earned';
  }

  @override
  String get badgeFirstMeasure => 'First Measure';

  @override
  String get badgeFirstMeasureDescription =>
      'Complete the skill assessment to discover your SoundSight level.';

  @override
  String get badgeSheetCollector => 'Sheet Collector';

  @override
  String get badgeSheetCollectorDescription =>
      'Save your first music sheet by uploading a file or capturing it with the camera.';

  @override
  String get badgeFirstComposer => 'First Composer';

  @override
  String get badgeFirstComposerDescription =>
      'Save your first composition, whether created manually or from a recording.';

  @override
  String get badgeMiddleC => 'Middle C';

  @override
  String get badgeMiddleCDescription =>
      'Complete lesson stage 3: The Middle C.';

  @override
  String get badgeFirstMelody => 'First Melody';

  @override
  String get badgeFirstMelodyDescription =>
      'Complete lesson stage 6: Play Twinkle Twinkle.';

  @override
  String get badgeGrowingMusician => 'Growing Musician';

  @override
  String get badgeGrowingMusicianDescription =>
      'Complete lesson stage 9: Play Fur Elise.';

  @override
  String get badgeChordBuilder => 'Chord Builder';

  @override
  String get badgeChordBuilderDescription =>
      'Complete lesson stage 12: Chords.';

  @override
  String get badgeMusicNavigator => 'Music Navigator';

  @override
  String get badgeMusicNavigatorDescription =>
      'Complete lesson stage 15: Nashville Number System.';

  @override
  String get badgeSoundSightMaster => 'SoundSight Master';

  @override
  String get badgeSoundSightMasterDescription =>
      'Complete all 16 lesson stages.';

  @override
  String get badgeUnlocked => 'Unlocked';

  @override
  String get badgeLocked => 'Locked';

  @override
  String get badgeChecking => 'Checking';

  @override
  String get badgeEarnedAnnouncement => 'Badge unlocked!';

  @override
  String get editProfileTooltip => 'Edit profile';

  @override
  String get profilePicture => 'Profile Picture';

  @override
  String get account => 'Account';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get preferences => 'Preferences';

  @override
  String get appAppearance => 'App appearance';

  @override
  String get assessment => 'Assessment';

  @override
  String get retryAssessmentStatus => 'Retry Assessment Status';

  @override
  String get loadingAssessment => 'Loading Assessment';

  @override
  String get startAssessment => 'Start Assessment';

  @override
  String get resumeAssessment => 'Resume Assessment';

  @override
  String get viewAssessmentResults => 'View Assessment Results';

  @override
  String get assessmentExpired => 'Assessment Expired';

  @override
  String get assessmentLoadFailedDescription =>
      'Unable to load the assessment. Tap to try again.';

  @override
  String get assessmentLoadingDescription =>
      'Checking your current assessment status.';

  @override
  String get assessmentNotStartedDescription =>
      'Start whenever you are ready. The timer has not begun.';

  @override
  String get assessmentInProgressDescription =>
      'Continue before the active 72-hour deadline.';

  @override
  String get assessmentCompletedDescription =>
      'Review your permanent level and section scores.';

  @override
  String get assessmentExpiredDescription =>
      'The assessment expired and cannot be retried. Your saved rank is kept; otherwise Beginner is assigned.';

  @override
  String get updatePersonalInformation => 'Update your personal information.';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get emailCannotBeChanged => 'Email cannot be changed';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get usernameRequired => 'Username cannot be empty.';

  @override
  String get profileSaveFailed =>
      'Unable to save profile changes. Please try again.';

  @override
  String get profilePictureSizeLimit =>
      'Profile picture must be smaller than 5 MB.';

  @override
  String get saveChangesQuestion => 'Save changes?';

  @override
  String get profileSaveConfirmation =>
      'Are you sure you want to update your profile information?';

  @override
  String get uploadingProfilePicture => 'Uploading profile picture...';

  @override
  String get savingProfileChanges => 'Saving profile changes...';

  @override
  String get pleaseWait => 'Please wait a moment.';

  @override
  String get myCompositions => 'My Compositions';

  @override
  String get newComposition => 'New Composition';

  @override
  String get yourPianoPieces => 'Your piano pieces';

  @override
  String get compositionsDescription =>
      'Create, play, and manage your simple melodies.';

  @override
  String get noCompositions => 'No compositions yet';

  @override
  String get noCompositionsDescription =>
      'Create your first piano piece using melodies, chords, and custom measures.';

  @override
  String get compositionsLoadError => 'Your compositions could not be loaded.';

  @override
  String get signInForCompositions => 'Sign in to view your compositions.';

  @override
  String get compositionSavedFilesReady =>
      'Composition saved and ready to view and play.';

  @override
  String get compositionSavedFilesPending =>
      'Composition saved safely. Your sheet music and playback files are not ready yet.';

  @override
  String get compositionSaved => 'Composition saved.';

  @override
  String compositionDeleted(String title) {
    return '\"$title\" was deleted.';
  }

  @override
  String get compositionMusicFilesReady => 'Your music files are ready.';

  @override
  String get compositionMusicFilesFailed =>
      'Your composition is saved, but the music files still could not be prepared. Try again when the service is available.';

  @override
  String get compositionDeleteFailed => 'The composition could not be deleted.';

  @override
  String get deleteCompositionQuestion => 'Delete composition?';

  @override
  String deleteCompositionConfirmation(String title) {
    return 'Are you sure you want to delete \"$title\"? This action cannot be undone.';
  }

  @override
  String get manual => 'Manual';

  @override
  String get recording => 'Recording';

  @override
  String get preparingMusicFiles => 'Preparing your sheet music and sound';

  @override
  String get musicFilesNeedUpdating => 'Music files need updating';

  @override
  String get musicFilesNotReady => 'Music files are not ready';

  @override
  String get musicFilesOutOfDateDescription =>
      'Your changes are saved. Prepare your music again to see and hear them.';

  @override
  String get musicFilesNotReadyDescription =>
      'Your sheet music and sound are not ready yet.';

  @override
  String get view => 'View';

  @override
  String get notSavedYet => 'Not saved yet';

  @override
  String lastEdited(String date) {
    return 'Last edited $date';
  }

  @override
  String get createYourPianoPiece => 'Create your piano piece';

  @override
  String get newCompositionManualDescription =>
      'Choose the starting title, key, tempo, and meter. You can change them later in the composition workspace.';

  @override
  String get newCompositionRecordingDescription =>
      'Choose a title, key, and meter. Tempo and measures will be detected from your performance.';

  @override
  String get compositionTitle => 'Composition Title';

  @override
  String get compositionTitleHint => 'Example: My First Song';

  @override
  String get compositionTitleRequired => 'Enter a composition title.';

  @override
  String get compositionTitleTooLong =>
      'The title must be 80 characters or fewer.';

  @override
  String get tempo => 'Tempo';

  @override
  String get tempoDescription =>
      'A lower BPM sounds slower. A higher BPM sounds faster.';

  @override
  String get tempoRangeHint => '40 to 200';

  @override
  String get validTempoRequired => 'Enter a valid tempo.';

  @override
  String get tempoRangeError => 'Tempo must be between 40 and 200 BPM.';

  @override
  String get detectedTempoDescription =>
      'Tempo and measure count will be detected from how you play.';

  @override
  String get compositionSettings => 'Composition Settings';

  @override
  String get compositionSettingsDescription =>
      'Set the musical structure for this piece.';

  @override
  String get keySignature => 'Key Signature';

  @override
  String get timeSignature => 'Time Signature';

  @override
  String get opening => 'Opening...';

  @override
  String get openRecorder => 'Open Recorder';

  @override
  String get startComposing => 'Start Composing';

  @override
  String get signInBeforeCreatingComposition =>
      'Sign in before creating a composition.';

  @override
  String get compositionDetails => 'Composition Details';

  @override
  String get editComposition => 'Edit Composition';

  @override
  String get deleteComposition => 'Delete Composition';

  @override
  String get pianoSolo => 'Piano Solo';

  @override
  String get keyLabel => 'Key';

  @override
  String get timeLabel => 'Time';

  @override
  String get editedLabel => 'Edited';

  @override
  String get loading => 'Loading';

  @override
  String get paused => 'Paused';

  @override
  String get playing => 'Playing';

  @override
  String get ready => 'Ready';

  @override
  String get listenToComposition => 'Listen to your composition';

  @override
  String get playFromBeginning => 'Play from beginning';

  @override
  String get compositionSummary => 'Composition Summary';

  @override
  String measureLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Measures',
      one: 'Measure',
    );
    return '$_temp0';
  }

  @override
  String noteLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notes',
      one: 'Note',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'Duration';

  @override
  String get musicFilesReady => 'Music files are ready';

  @override
  String get musicFilesReadyDescription =>
      'Your sheet music is ready to view and play.';

  @override
  String musicFilesPrepared(String date) {
    return 'Prepared $date.';
  }

  @override
  String get retryGeneration => 'Prepare music';

  @override
  String get checkingPublicationStatus => 'Checking publication status...';

  @override
  String get publishingUpdateProgress => 'Publishing Update...';

  @override
  String get unpublishingProgress => 'Unpublishing...';

  @override
  String get publishingProgress => 'Publishing...';

  @override
  String get publishUpdate => 'Publish Update';

  @override
  String get publish => 'Publish';

  @override
  String get unpublishComposition => 'Unpublish Composition';

  @override
  String get publishComposition => 'Publish Composition';

  @override
  String get deletingProgress => 'Deleting...';

  @override
  String get compositionHasNoNotes =>
      'This composition does not have any notes yet.';

  @override
  String get compositionValidationFailed =>
      'This composition contains invalid data and cannot be played.';

  @override
  String get compositionPlaybackFailed =>
      'The composition could not be played. Check the piano audio files.';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get addNoteBeforePublishing =>
      'Add at least one note before publishing.';

  @override
  String get prepareFilesBeforePublishing =>
      'Prepare your sheet music and sound before sharing your composition.';

  @override
  String get compositionUnpublished => 'Composition unpublished successfully.';

  @override
  String get compositionUpdatePublished =>
      'Composition update published successfully.';

  @override
  String get compositionPublished => 'Composition published successfully.';

  @override
  String get compositionUnpublishFailed =>
      'The composition could not be unpublished.';

  @override
  String get compositionPublishFailed =>
      'Your composition could not be shared right now. Please try again.';

  @override
  String get compositionPublishUnauthorized =>
      'SoundSight could not confirm your sign-in. Please try again in a moment.';

  @override
  String get updatedCompositionLoadFailed =>
      'The updated composition could not be loaded.';

  @override
  String get prepareLatestFilesBeforeAr =>
      'Prepare your updated music before starting AR Practice.';

  @override
  String get generatedMidiMissing =>
      'The notes needed for this practice mode are not ready.';

  @override
  String get prepareLatestFilesBeforeSightReading =>
      'Prepare your updated music before starting Sight Reading.';

  @override
  String get generatedPracticeFilesMissing =>
      'Your music is not ready for practice yet.';

  @override
  String publishUpdateQuestion(String title) {
    return 'Publish the latest changes to \"$title\"?';
  }

  @override
  String publishCompositionQuestion(String title) {
    return 'Publish \"$title\"?';
  }

  @override
  String get publishUpdateDescription =>
      'Your updated sheet music will be shared. Earlier versions, likes, comments, and saves will stay.';

  @override
  String get publishCompositionDescription =>
      'Your sheet music will be shared with other SoundSight users.';

  @override
  String get unpublishCompositionQuestion => 'Unpublish composition?';

  @override
  String unpublishCompositionConfirmation(String title) {
    return '\"$title\" and all of its published versions will be removed from the community feed.';
  }

  @override
  String get unpublish => 'Unpublish';

  @override
  String get unpublishingComposition => 'Unpublishing composition...';

  @override
  String get unpublishingCompositionDescription =>
      'Removing your shared sheet music from the community. Please wait.';

  @override
  String get generatedPreview => 'Music preview';

  @override
  String get generatedPreviewDescription =>
      'Review your sheet music and listen before publishing.';

  @override
  String get compositionPlayback => 'Composition playback';

  @override
  String get loadingComposition => 'Loading your composition...';

  @override
  String get playingComposition => 'Playing your composition';

  @override
  String get listenGeneratedComposition => 'Listen to your composition';

  @override
  String get sheetMusic => 'Sheet music';

  @override
  String get fullScreen => 'Full screen';

  @override
  String get sheetMusicLoadFailed => 'The sheet music could not be loaded.';

  @override
  String get checkConnectionTryAgain =>
      'Check your connection, then try again.';

  @override
  String get compositionSettingsTooltip => 'Composition settings';

  @override
  String get saveCompositionTooltip => 'Save composition';

  @override
  String get automaticDurationDescription =>
      'Automatic follows how long you hold the MIDI keys.';

  @override
  String get automaticKeyHoldHelper => 'Automatic uses key hold time.';

  @override
  String get pianoKeyboard => 'Piano Keyboard';

  @override
  String get swipeHorizontally => 'Swipe horizontally';

  @override
  String get back => 'Back';

  @override
  String get forward => 'Forward';

  @override
  String get moveBackUsingDuration => 'Move back using selected duration';

  @override
  String get moveForwardUsingDuration => 'Move forward using selected duration';

  @override
  String get rest => 'Rest';

  @override
  String get insertRest => 'Insert Rest';

  @override
  String get insertRestUsingDuration => 'Insert rest using selected duration';

  @override
  String get overview => 'Overview';

  @override
  String get toggleSongOverview => 'Show or hide full-song overview';

  @override
  String get saving => 'Saving';

  @override
  String get savingEllipsis => 'Saving...';

  @override
  String get saveComposition => 'Save Composition';

  @override
  String get beat => 'beat';

  @override
  String get beats => 'beats';

  @override
  String selectedNotePosition(
    int measure,
    String beat,
    String duration,
    String unit,
  ) {
    return 'Measure $measure • Beat $beat • $duration $unit';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get tied => 'Tied';

  @override
  String get addMeasure => 'Add Measure';

  @override
  String get deleteSelection => 'Delete Selection';

  @override
  String get unsupportedPianoKey =>
      'That piano key is outside the supported A0 to C8 range.';

  @override
  String get selectSingleNoteBeforePlaying =>
      'Select only one note, or clear the selection, before playing.';

  @override
  String get clearSelectedNoteBeforeChord =>
      'Clear the selected note before entering a chord.';

  @override
  String get stopPlaybackBeforeEditing =>
      'Stop playback before editing the composition.';

  @override
  String compositionNoteLimitReached(int count, int maximum) {
    return 'This composition now has $count of the $maximum allowed notes.';
  }

  @override
  String get editingRecordedCompositionNotice =>
      'Edit the notes from your recording. Timing may shift slightly to fit the editor. Your original performance is kept.';

  @override
  String get recordingEditInvalid =>
      'This recording could not be opened for editing. Its original performance has not been changed.';

  @override
  String recordingEditNoteLimit(int maximum) {
    return 'Editing this recording requires more than $maximum note entries because held notes span measures. The recording has not been changed.';
  }

  @override
  String recordingEditMeasureLimit(int maximum) {
    return 'This recording needs more than $maximum measures in the editor. The recording has not been changed.';
  }

  @override
  String get compositionEditConflict =>
      'This composition changed or started processing. Return to its details and reopen the editor to load the latest version. Your edits have not been saved.';

  @override
  String get pianoNotePlaybackFailed => 'The piano note could not be played.';

  @override
  String get measureActionUnavailable =>
      'That measure action is not available.';

  @override
  String get selectNoteFirst => 'Select at least one note first.';

  @override
  String notesCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes copied.',
      one: '1 note copied.',
    );
    return '$_temp0';
  }

  @override
  String get selectChordFirst => 'Select a chord first.';

  @override
  String get addNoteBeforePlaying => 'Add at least one note before playing.';

  @override
  String get compositionSaveFailed => 'The composition could not be saved.';

  @override
  String get chordMode => 'Chord Mode';

  @override
  String chordNoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get allowStacking => 'Allow stacking';

  @override
  String get chordModeDescription =>
      'Allow multiple notes to start on the same beat.';

  @override
  String chordNotesCombined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes combined',
      one: '1 note combined',
    );
    return '$_temp0';
  }

  @override
  String get finishChord => 'Finish Chord';

  @override
  String get layerNotes => 'Layer Notes';

  @override
  String measureBeatPosition(int measure, String beat) {
    return 'Measure $measure • Beat $beat';
  }

  @override
  String get independentNotes => 'Independent notes';

  @override
  String addNextNoteHere(String position) {
    return '$position — add the next note here.';
  }

  @override
  String get layerNotesDescription =>
      'Add shorter notes while another note continues playing.';

  @override
  String get undo => 'Undo';

  @override
  String get redo => 'Redo';

  @override
  String get copy => 'Copy';

  @override
  String get paste => 'Paste';

  @override
  String get selectAll => 'Select All';

  @override
  String get removeTie => 'Remove Tie';

  @override
  String get tieToNext => 'Tie to Next';

  @override
  String get deleteWholeChord => 'Delete Whole Chord';

  @override
  String get historyAndEditing => 'History and editing';

  @override
  String get performanceSettings => 'Performance settings';

  @override
  String get performance => 'Performance';

  @override
  String get performanceDescription =>
      'Adjust playback and how new notes sound.';

  @override
  String get volume => 'Volume';

  @override
  String get noteVelocity => 'Note velocity';

  @override
  String get fromCursor => 'From cursor';

  @override
  String get loopMeasure => 'Loop measure';

  @override
  String get sustain => 'Sustain';

  @override
  String get metronome => 'Metronome';

  @override
  String get resume => 'Resume';

  @override
  String get playback => 'Playback';

  @override
  String get pianoRoll => 'Piano Roll';

  @override
  String measureNumber(int number) {
    return 'Measure $number';
  }

  @override
  String get deleteSelectedNote => 'Delete selected note';

  @override
  String get deleteSelectedNotes => 'Delete selected notes';

  @override
  String get measures => 'Measures';

  @override
  String get measure => 'Measure';

  @override
  String totalCount(int count) {
    return '$count total';
  }

  @override
  String get previousMeasure => 'Previous measure';

  @override
  String get nextMeasure => 'Next measure';

  @override
  String get previousOctave => 'Previous octave';

  @override
  String get selectOctave => 'Select octave';

  @override
  String octaveNumber(int number) {
    return 'Octave $number';
  }

  @override
  String octaveWithRange(int number, String range) {
    return 'Octave $number - $range';
  }

  @override
  String get nextOctave => 'Next octave';

  @override
  String get viewAllNotes => 'View all notes';

  @override
  String notesBelowOctave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes below this octave',
      one: '1 note below this octave',
    );
    return '$_temp0';
  }

  @override
  String notesAboveOctave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes above this octave',
      one: '1 note above this octave',
    );
    return '$_temp0';
  }

  @override
  String get tapPianoKeyToAdd => 'Tap a piano key to add a note';

  @override
  String get noNotesInOctave => 'No notes in this octave';

  @override
  String get allNotes => 'All Notes';

  @override
  String get noNotesAdded => 'No notes have been added yet.';

  @override
  String beatWithNotes(String beat, String notes) {
    return 'Beat $beat: $notes';
  }

  @override
  String pianoKeySemanticLabel(String key) {
    return 'Piano key $key';
  }

  @override
  String get measureActions => 'Measure actions';

  @override
  String get addMeasureAfter => 'Add measure after';

  @override
  String get insertMeasureBefore => 'Insert measure before';

  @override
  String get duplicateMeasure => 'Duplicate measure';

  @override
  String get moveMeasureLeft => 'Move measure left';

  @override
  String get moveMeasureRight => 'Move measure right';

  @override
  String get clearMeasure => 'Clear measure';

  @override
  String get deleteMeasure => 'Delete measure';

  @override
  String get wholeNote => 'Whole';

  @override
  String get dottedHalfNote => 'Dotted Half';

  @override
  String get halfNote => 'Half';

  @override
  String get dottedQuarterNote => 'Dotted Quarter';

  @override
  String get quarterNote => 'Quarter';

  @override
  String get dottedEighthNote => 'Dotted Eighth';

  @override
  String get eighthNote => 'Eighth';

  @override
  String get triplet => 'Triplet';

  @override
  String get sixteenthNote => 'Sixteenth';

  @override
  String get chooseLengthBeforePiano =>
      'Choose the length before tapping a piano key.';

  @override
  String get automatic => 'Automatic';

  @override
  String get chooseNoteDuration => 'Choose Note Duration';

  @override
  String get chooseFixedOrKeyHold =>
      'Choose a fixed length or let your key hold set it.';

  @override
  String get chooseNextNoteLength => 'Choose how long the next note will be.';

  @override
  String get useKeyHoldTime => 'Use key hold time';

  @override
  String get swipeToViewPiano => 'Swipe horizontally to view the piano';

  @override
  String get apply => 'Apply';

  @override
  String get saveCompositionQuestion => 'Save composition?';

  @override
  String get replaceSavedCompositionDescription =>
      'Your current changes will replace the previously saved version.';

  @override
  String get createCompositionFilesDescription =>
      'Your composition and its music files will be created.';

  @override
  String get keepEditing => 'Keep Editing';

  @override
  String get discardUnsavedChanges => 'Discard unsaved changes?';

  @override
  String get discardUnsavedChangesDescription =>
      'Your changes will be lost if you leave without saving.';

  @override
  String get discard => 'Discard';

  @override
  String get switchCamera => 'Switch camera';

  @override
  String get generatingCompositionFiles =>
      'Preparing your sheet music and sound...';

  @override
  String get keepScreenOpen => 'Please keep this screen open.';

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get startRecording => 'Start recording';

  @override
  String get noCameraAvailable => 'No camera is available on this device.';

  @override
  String get cameraOpenFailed => 'The camera could not be opened.';

  @override
  String get recordingMicrophonePermissionRequired =>
      'Allow microphone access to record video with sound.';

  @override
  String recordingNoteLimitWarning(int current, int maximum) {
    return 'You have captured $current of the $maximum-note limit.';
  }

  @override
  String recordingNoteLimitReached(int maximum) {
    return 'The $maximum-note limit was reached. Release held keys to finish.';
  }

  @override
  String get recordingStartFailed => 'Could not start recording.';

  @override
  String get recordingLengthWarning =>
      'You are close to the maximum recording length.';

  @override
  String get recordingLengthReached =>
      'The maximum recording length was reached.';

  @override
  String get releaseHeldKeysToFinish =>
      'Release the held keys to finish the recording.';

  @override
  String get cameraSaveRestarted =>
      'The camera could not finish saving the video. The camera was restarted.';

  @override
  String get videoRecordingFailed => 'The video recording failed.';

  @override
  String get noNotesRecorded => 'No notes were recorded';

  @override
  String get noNotesRecordedDescription =>
      'Play at least one complete note on the connected MIDI piano before stopping.';

  @override
  String get recordAgain => 'Record Again';

  @override
  String get compositionCreated => 'Composition created successfully.';

  @override
  String get compositionNotSaved => 'Composition not saved';

  @override
  String get recordingStillAvailable =>
      'Your recording is still available. Check your connection and try saving again.';

  @override
  String get retrySave => 'Retry Save';

  @override
  String get filesNotGenerated => 'Music not ready';

  @override
  String get filesNotGeneratedDescription =>
      'Your composition is saved. We couldn\'t finish preparing its sheet music and sound. You can try again.';

  @override
  String get finish => 'Finish';

  @override
  String get recordingComplete => 'Recording Complete';

  @override
  String get recordedVideoSaveQuestion => 'Save this video to your device?';

  @override
  String get recordedVideoSaveDescription =>
      'Your video uses clean piano audio from the MIDI keyboard. Choose where to save a copy now; the temporary video is removed when you continue.';

  @override
  String get preparingMidiRecordingDescription =>
      'Preparing clean piano sound for your recording on this device.';

  @override
  String get midiRecordingPreparationFailed =>
      'The clean piano audio could not be prepared. Try again, or continue without saving the video.';

  @override
  String get saveRecordedVideo => 'Save video';

  @override
  String get recordedVideoSaved => 'Video saved';

  @override
  String get recordedVideoSaveFailed =>
      'Could not save the video. Choose another location and try again.';

  @override
  String get capturedNotes => 'Captured notes';

  @override
  String get detectedTempo => 'Detected tempo';

  @override
  String get calculatedMeasures => 'Calculated measures';

  @override
  String get generate => 'Prepare music';

  @override
  String get exploreMusic => 'Explore music';

  @override
  String get exploreMusicDescription =>
      'View music sheets shared by other SoundSight users.';

  @override
  String get noPublishedCompositions => 'No published compositions yet';

  @override
  String get noPublishedCompositionsDescription =>
      'Published music sheets from the SoundSight community will appear here.';

  @override
  String get publishedCompositionsLoadFailed =>
      'Published compositions could not be loaded.';

  @override
  String get checkConnectionFirestorePermissions =>
      'Check your connection and try again.';

  @override
  String get signInForPublishedCompositions =>
      'Sign in to view published compositions.';

  @override
  String publishedCompositionUnpublished(String title) {
    return '\"$title\" was unpublished.';
  }

  @override
  String get signInForSavedSheets => 'Sign in to view saved compositions.';

  @override
  String get savedSheetsSignedOutDescription =>
      'Your saved composition versions will appear here.';

  @override
  String get savedSheetsLoadFailed => 'Saved compositions could not be loaded.';

  @override
  String get noSavedSheets => 'No saved compositions yet';

  @override
  String get noSavedSheetsDescription =>
      'Save a published version to find it here.';

  @override
  String publishedBy(String author) {
    return 'By $author';
  }

  @override
  String versionLabel(int version) {
    return 'Version $version';
  }

  @override
  String compositionMeasureCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count measures',
      one: '1 measure',
    );
    return '$_temp0';
  }

  @override
  String compositionNoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get saved => 'Saved';

  @override
  String get viewSheet => 'View Sheet';

  @override
  String get likeUpdateFailed => 'The like could not be updated.';

  @override
  String get savedCompositionUpdateFailed =>
      'The saved composition could not be updated.';

  @override
  String get removeSavedSheetQuestion => 'Remove saved composition?';

  @override
  String get saveSheetQuestion => 'Save this composition?';

  @override
  String removeSavedSheetDescription(String title, int version) {
    return 'Remove \"$title\" version $version from Saved Compositions?';
  }

  @override
  String saveSheetDescription(String title, int version) {
    return 'Save \"$title\" version $version so you can find it later in Saved Compositions?';
  }

  @override
  String get recentlyPublished => 'Recently published';

  @override
  String publishedOn(String date) {
    return 'Published $date';
  }

  @override
  String get stopPlaybackTooltip => 'Stop playback';

  @override
  String get playCompositionTooltip => 'Play composition';

  @override
  String get publishedSightReadingUnavailable =>
      'Sight Reading files are unavailable. Ask the owner to publish the composition again.';

  @override
  String get publishedArFileUnavailable =>
      'This composition is not ready for AR Practice. Ask its creator to publish it again.';

  @override
  String get publishedSheetLoadFailed => 'The music sheet could not be loaded.';

  @override
  String get checkConnectionStoragePermissions =>
      'Check your connection and try again.';

  @override
  String commentsVersion(int version) {
    return 'Comments • V$version';
  }

  @override
  String get commentsLoadFailed => 'Comments could not be loaded.';

  @override
  String get noCommentsYet => 'No comments yet';

  @override
  String get noCommentsDescription => 'Be the first to share your thoughts.';

  @override
  String get deleteCommentTooltip => 'Delete comment';

  @override
  String get writeComment => 'Write a comment...';

  @override
  String get commentPostFailed => 'The comment could not be posted.';

  @override
  String get deleteCommentQuestion => 'Delete comment?';

  @override
  String get deleteCommentDescription =>
      'This comment will be removed permanently.';

  @override
  String get commentDeleteFailed => 'The comment could not be deleted.';

  @override
  String get justNow => 'Just now';

  @override
  String get sheetAddedJustNow => 'Added just now';

  @override
  String sheetAddedAgo(String time) {
    return 'Added $time';
  }

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds ago',
      one: '1 second ago',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get namePianoSetup => 'Name this piano setup';

  @override
  String get pianoSetupName => 'Piano setup name';

  @override
  String get pianoSetupNameHint => 'Example: Bedroom Piano';

  @override
  String get enterPianoSetupName => 'Enter a name for this piano setup.';

  @override
  String get searchingForPiano => 'Searching for piano';

  @override
  String get pointCameraAtKeyboard => 'Point the camera at the piano keyboard';

  @override
  String get moveFartherBack => 'Move farther back';

  @override
  String get makeMorePianoKeysVisible =>
      'Make more piano keys visible in the camera';

  @override
  String get keepKeyboardClear => 'Keep the keyboard clear';

  @override
  String get moveObjectsOutOfView =>
      'Move your hands and other objects out of view';

  @override
  String get holdPhoneSteady => 'Hold the phone steady';

  @override
  String get keepCameraStill => 'Keep the camera still for a moment';

  @override
  String get pianoDetected => 'Piano detected';

  @override
  String get visibleKeyboardReady => 'The visible keyboard area is ready';

  @override
  String get checkVisibleKeys => 'Check the visible keys';

  @override
  String get dragCornersAroundKeys =>
      'Drag the white corners so they surround the piano keys';

  @override
  String get selectMiddleC => 'Select Middle C';

  @override
  String get tapMiddleCInCamera =>
      'Tap Middle C on the piano shown by the camera';

  @override
  String get connectingToPiano => 'Connecting to your piano';

  @override
  String get pianoConnectionNeeded => 'Piano connection needed';

  @override
  String get searchingAvailableKeyboard =>
      'Searching for an available keyboard';

  @override
  String reconnectOrUseManualGuide(String status) {
    return '$status. Reconnect or use the manual guide.';
  }

  @override
  String get middleCFound => 'Middle C found';

  @override
  String get releaseMiddleCToContinue => 'Release Middle C to continue';

  @override
  String get tapSameKeyInCamera => 'Tap the same key in the camera view';

  @override
  String get findMiddleC => 'Find Middle C';

  @override
  String get pressWhiteKeyNearCenter =>
      'Press any white key near the keyboard center';

  @override
  String get blackKeyPressed =>
      'That was a black key. Press a nearby white key.';

  @override
  String get left => 'left';

  @override
  String get right => 'right';

  @override
  String moveWhiteKeys(int count, String direction) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count white keys',
      one: '1 white key',
    );
    return 'Move $_temp0 $direction.';
  }

  @override
  String get pianoKeysReady => 'Piano keys ready';

  @override
  String get checkKeyLabels =>
      'Check that each label is placed on the correct key';

  @override
  String get middleCSelected => 'Middle C selected';

  @override
  String get moveBackForMoreKeys =>
      'Move farther back if you want to include more keys';

  @override
  String get connectingToDigitalPiano => 'Connecting to your digital piano';

  @override
  String get digitalPianoNotConnected => 'Digital piano not connected';

  @override
  String get connectPianoOrUseManualGuide =>
      'Connect it to find Middle C, or use the manual guide';

  @override
  String get releaseMiddleCThenAlign =>
      'Release it, then use this key to line up the saved shapes';

  @override
  String get useMiddleCAsGuide => 'Use Middle C as your guide';

  @override
  String get alignSavedC4Shape =>
      'Line up the saved C4 shape with this key on your piano';

  @override
  String get alignPianoSetup => 'Line up your piano setup';

  @override
  String get matchSavedShapes =>
      'Match the saved shapes with the piano, then continue';

  @override
  String get pianoSetupLoaded => 'Piano setup loaded';

  @override
  String get pianoSetupSaved => 'Piano setup saved';

  @override
  String get pianoSetupPreparationFailed =>
      'This piano setup could not be prepared';

  @override
  String get pianoSetupDefaultName => 'Piano setup';

  @override
  String pianoSetupReady(String name) {
    return '\"$name\" is ready to use';
  }

  @override
  String get savingPianoSetup => 'Saving your piano setup';

  @override
  String get keepOpenWhileSavingSetup =>
      'Keep this screen open until saving is complete';

  @override
  String get pianoSetupNotSaved => 'Piano setup not saved';

  @override
  String get loadingPianoSetup => 'Loading your piano setup';

  @override
  String get preparingSavedPianoKeys => 'Preparing your saved piano keys';

  @override
  String get noRearCameraAvailable =>
      'No rear camera is available on this device.';

  @override
  String get calibrationCameraOpenFailed =>
      'SoundSight could not open the camera. Check the camera permission and try again.';

  @override
  String get recalibrate => 'Recalibrate';

  @override
  String get useMidiGuide => 'Use MIDI guide';

  @override
  String get connecting => 'Connecting';

  @override
  String get useManualGuide => 'Use manual guide';

  @override
  String get adjustVisibleKeys => 'Adjust visible keys';

  @override
  String get savePianoSetup => 'Save piano setup';

  @override
  String get setUpAgain => 'Set up again';

  @override
  String get makeChanges => 'Make changes';

  @override
  String get useAction => 'Use';

  @override
  String get keysAreVisible => 'Keys are visible';

  @override
  String get pianoSetupSaveFailed =>
      'Could not save your piano setup. Check your internet connection and try again.';

  @override
  String get needHelpFindingMiddleC => 'Need help finding Middle C?';

  @override
  String get middleCHelpSavedAlignment =>
      'Connect your digital piano with its USB or MIDI cable before positioning the phone. SoundSight will guide you to Middle C, then you can use that key to line up the saved shapes with your piano.';

  @override
  String get middleCHelpNewCalibration =>
      'Connect your digital piano with its USB or MIDI cable before positioning the phone. After the piano keys are visible, SoundSight will guide you to Middle C.';

  @override
  String get manualGuide => 'Manual guide';

  @override
  String get iKnowMiddleC => 'I know it';

  @override
  String get connectPiano => 'Connect piano';

  @override
  String get digitalPianoNotFound => 'Digital piano not found';

  @override
  String get digitalPianoNotFoundDescription =>
      'Make sure your digital piano is turned on and its cable is connected to this phone. You can also find Middle C by looking at the black keys.';

  @override
  String get findMiddleCManually => 'Find Middle C manually';

  @override
  String findMiddleCManuallyDescription(String instruction) {
    return 'Near the center of the keyboard, find a group of two black keys. Middle C, sometimes labeled C4, is the white key immediately to the left of that pair. $instruction';
  }

  @override
  String get manualGuideSavedAlignment =>
      'Use Middle C as a reference while positioning the phone until the shapes on screen line up with the piano keys.';

  @override
  String get manualGuideBeforeCalibration =>
      'Position the phone so the piano keys are visible, then tap Middle C on the camera view when asked.';

  @override
  String get manualGuideTapKey => 'Tap that white key in the camera view.';

  @override
  String get gotIt => 'Got it';

  @override
  String get digitalPianoDisconnected => 'Your digital piano was disconnected';

  @override
  String get searching => 'Searching';

  @override
  String get noDigitalPianoFound => 'No digital piano found';

  @override
  String connectedDevice(String device) {
    return 'Connected: $device';
  }

  @override
  String get digitalPianoConnected => 'Digital piano connected';

  @override
  String digitalPianoReadyForCalibration(String device) {
    return '$device is ready. Keep it connected, then position the phone over the keyboard.';
  }

  @override
  String digitalPianoReady(String device) {
    return '$device is ready to use.';
  }

  @override
  String get connectionFailed => 'Connection failed';

  @override
  String get songStillLoading => 'The song is still loading. Try again.';

  @override
  String get noPlayableKeys => 'no playable keys';

  @override
  String remainingNotes(String notes, int count) {
    return '$notes, and $count more';
  }

  @override
  String get morePianoKeysNeeded => 'More piano keys are needed';

  @override
  String morePianoKeysDescription(
    String requiredRange,
    String calibrationRange,
    String missingNotes,
  ) {
    return 'This song uses notes from $requiredRange, but the camera can currently see $calibrationRange.\n\nKeys outside the camera view: $missingNotes\n\nMove the phone farther back and set up the piano again, or choose another saved piano setup that shows all of these keys.';
  }

  @override
  String get reviewPianoSetup => 'Review piano setup';

  @override
  String get preparePhoneForCalibration => 'Prepare your phone';

  @override
  String get preparePhoneForCalibrationDescription =>
      'Set up your phone before calibration so SoundSight can detect the piano accurately.';

  @override
  String get mountPhoneSecurely =>
      'Mount the phone securely on an arm, stand, or stable holder.';

  @override
  String get useLandscapeOrientation =>
      'Rotate the phone to landscape orientation.';

  @override
  String get keepPianoKeysVisible =>
      'Position the camera above the keyboard and keep all keys you plan to use visible.';

  @override
  String get useClearLighting =>
      'Use even lighting and avoid strong shadows or glare.';

  @override
  String get keepPhoneFixed =>
      'Keep the phone fixed throughout calibration and practice.';

  @override
  String get clearKeyboardBeforeDetection =>
      'Remove hands and other objects while SoundSight detects the keyboard.';

  @override
  String get calibrationGuideTitle => 'Calibration guide';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get startCalibration => 'Start calibration';

  @override
  String get calibrationGuideImageUnavailable =>
      'This guide image could not be displayed.';

  @override
  String get calibrationGuideMountTitle => 'Mount and position your phone';

  @override
  String get calibrationGuideMountDescription =>
      'Secure your phone to an arm, stand, or stable holder. Keep it in landscape above the keyboard, with the rear camera facing the keys. Use even lighting, avoid strong shadows, and do not move the phone during calibration.';

  @override
  String get calibrationGuideDetectedGroupTitle =>
      'Review the detected key group';

  @override
  String get calibrationGuideDetectedGroupDescription =>
      'SoundSight will place a green outline around the group of keys it detected. This outlined group—not every key visible in the camera—is the area the app will use.';

  @override
  String get calibrationGuideDetectedGroupEmphasis =>
      'Do not expand the outline to cover all visible keys.';

  @override
  String get calibrationGuideAdjustCornersTitle =>
      'Fit the corners to that group';

  @override
  String get calibrationGuideAdjustCornersDescription =>
      'Drag each white corner so the green outline follows the four outer corners of the detected key group. Include the full length of those keys, but leave any keys outside that group out of the outline.';

  @override
  String get calibrationGuideAdjustCornersEmphasis =>
      'Outline only the group SoundSight selected.';

  @override
  String get calibrationGuideMiddleCTitle => 'Select Middle C (C4)';

  @override
  String get calibrationGuideMiddleCDescription =>
      'When the key labels appear, tap C4 in the camera view. It is the white key immediately to the left of a group of two black keys near the middle of the keyboard. Check that the other labels line up before saving.';

  @override
  String get pianoSetupScreenTitle => 'Piano Setup';

  @override
  String get deleteAllPianoSetupsTooltip => 'Delete all piano setups';

  @override
  String get preparingSong => 'Preparing song...';

  @override
  String get newPianoSetup => 'New piano setup';

  @override
  String get choosePianoSetup => 'Choose your piano setup';

  @override
  String get savedPianoSetup => 'Saved piano setup';

  @override
  String pianoSetupLastSaved(String date, String time) {
    return 'Last saved $date at $time';
  }

  @override
  String get deletePianoSetupQuestion => 'Delete piano setup?';

  @override
  String deletePianoSetupDescription(String name) {
    return 'This permanently deletes \"$name\". This cannot be undone.';
  }

  @override
  String pianoSetupDeleted(String name) {
    return '\"$name\" was deleted.';
  }

  @override
  String get pianoSetupDeleteFailed => 'The piano setup could not be deleted.';

  @override
  String get deleteAllPianoSetupsQuestion => 'Delete all piano setups?';

  @override
  String get deleteAllPianoSetupsDescription =>
      'Every saved piano setup will be permanently deleted. This cannot be undone.';

  @override
  String get allPianoSetupsDeleted => 'All piano setups were deleted.';

  @override
  String get somePianoSetupsDeleteFailed =>
      'Some piano setups could not be deleted.';

  @override
  String get noSavedPianoSetups => 'No saved piano setups yet';

  @override
  String get createPianoSetupDescription =>
      'Create a piano setup so SoundSight knows where the keys are.';

  @override
  String get loadingYourPianoSetups => 'Loading your piano setups...';

  @override
  String get pianoSetupsLoadFailed => 'Could not load your piano setups.';

  @override
  String get checkConnectionThenTryAgain =>
      'Check your connection, then try again.';

  @override
  String get songPreparationForArFailed =>
      'Could not prepare this song for AR Practice.';

  @override
  String get selectedPianoSetupLoadFailed =>
      'Could not load the selected piano setup.';

  @override
  String get synthesiaPerformanceMode => 'Performance Mode';

  @override
  String get synthesiaWaitMode => 'Wait Mode';

  @override
  String get synthesiaPerformanceModeDescription =>
      'Play with the moving timeline while your pitch and timing are evaluated.';

  @override
  String get synthesiaWaitModeDescription =>
      'Practice at your own pace while the timeline waits for every note or chord.';

  @override
  String get synthesiaPerformanceDetailMovingNotes =>
      'The falling notes continue moving when a note is missed.';

  @override
  String get synthesiaPerformanceDetailEvaluation =>
      'Your notes, timing, chords, and held-note lengths are evaluated.';

  @override
  String get synthesiaPerformanceDetailSkillTiming =>
      'Your timing allowance follows your current player level.';

  @override
  String get synthesiaWaitDetailNoTimeLimit =>
      'There is no time limit while you practice.';

  @override
  String get synthesiaWaitDetailHoldNotes =>
      'Hold long notes while later notes and chords continue toward the line.';

  @override
  String get synthesiaWaitDetailReleaseKeys =>
      'Release each key after its falling note has been fully consumed.';

  @override
  String get synthesiaWaitDetailDragTimeline =>
      'Drag vertically through the falling-note area to revisit another part of the score.';

  @override
  String synthesiaSwitchToModeQuestion(String mode) {
    return 'Switch to $mode?';
  }

  @override
  String get synthesiaSwitchMode => 'Switch Mode';

  @override
  String get synthesiaConnectMidiKeyboard => 'Connect your MIDI keyboard';

  @override
  String get synthesiaPerformanceRequiresMidi =>
      'Performance Mode needs your MIDI keyboard to evaluate the notes you play and their timing.';

  @override
  String get synthesiaWaitRequiresMidi =>
      'Wait Mode needs your MIDI keyboard to hear each note and move the timeline forward.';

  @override
  String get synthesiaConnectMidi => 'Connect MIDI';

  @override
  String get synthesiaMidiDisconnected => 'MIDI disconnected';

  @override
  String get synthesiaSearchingMidiPiano => 'Searching for MIDI piano...';

  @override
  String get synthesiaNoMidiPianoDetected => 'No MIDI piano detected';

  @override
  String synthesiaConnectingToDevice(String device) {
    return 'Connecting to $device...';
  }

  @override
  String get synthesiaMidiConnectionFailed => 'MIDI connection failed.';

  @override
  String get synthesiaCouldNotConnectMidiPiano =>
      'Could not connect to the MIDI piano';

  @override
  String get synthesiaConnectionRestoredStartAgain =>
      'Connection restored. Start again when you are ready.';

  @override
  String get synthesiaConnectionRestoredPlayAgain =>
      'Connection restored—play this part again.';

  @override
  String get synthesiaNoMp3Preview => 'This score has no audio preview.';

  @override
  String get synthesiaMp3PlaybackFailed =>
      'The audio preview could not be played.';

  @override
  String get synthesiaTryAgainHoldFullLength =>
      'Try again—hold each key for its full note length.';

  @override
  String get synthesiaTryHighlightedAgain =>
      'Try the highlighted note or chord again.';

  @override
  String get synthesiaReleaseMistakenNotes =>
      'Release the mistaken notes, then try this part again.';

  @override
  String get synthesiaReleaseChordPressTogether =>
      'Release the chord, then press its notes together.';

  @override
  String get synthesiaCorrectNotesKeepHolding => 'Correct notes—keep holding.';

  @override
  String synthesiaNoteHeldTooLong(String note) {
    return '$note was held too long';
  }

  @override
  String synthesiaReleaseAllNoteHeldTooLong(String note) {
    return 'Release all keys—$note was held too long.';
  }

  @override
  String synthesiaReleaseNotes(String notes) {
    return 'Release $notes';
  }

  @override
  String synthesiaPlayNotes(String notes) {
    return 'Play $notes';
  }

  @override
  String synthesiaHoldWhilePlaying(String heldNotes, String expectedNotes) {
    return 'Hold $heldNotes while playing $expectedNotes';
  }

  @override
  String get synthesiaGetReadyNextNote => 'Get ready for the next note.';

  @override
  String synthesiaNoteReleasedTooSoon(String note) {
    return '$note was released too soon';
  }

  @override
  String get synthesiaReleasedTooSoonTryAgain =>
      'Released too soon—release all keys and try again.';

  @override
  String get synthesiaReleaseAllBeforeMoving =>
      'Release all keys before moving to another part.';

  @override
  String get synthesiaPerfect => 'Perfect!';

  @override
  String get synthesiaExerciseCompleted => 'Exercise Completed';

  @override
  String get synthesiaCompletedWithoutMistakes =>
      'You completed the score without any mistakes.';

  @override
  String synthesiaCompletedWithMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You completed the score with $count mistakes. Review the detailed feedback below.',
      one:
          'You completed the score with 1 mistake. Review the detailed feedback below.',
    );
    return '$_temp0';
  }

  @override
  String get synthesiaCorrectOnTime => 'Correct on time';

  @override
  String get synthesiaWrongNotes => 'Wrong notes';

  @override
  String get synthesiaNotPlayed => 'Not played';

  @override
  String get synthesiaPlayedOnTime => 'Played on time';

  @override
  String get synthesiaMusicLength => 'Music length';

  @override
  String get synthesiaCompleted => 'Completed';

  @override
  String get synthesiaFirstTry => 'First try';

  @override
  String get synthesiaMistakes => 'Mistakes';

  @override
  String get synthesiaTime => 'Time';

  @override
  String get synthesiaNoLimit => 'No limit';

  @override
  String get synthesiaScoreLabel => 'SCORE';

  @override
  String get synthesiaSavingResult => 'Saving Synthesia performance result...';

  @override
  String get synthesiaResultSaved => 'Synthesia performance result saved';

  @override
  String get synthesiaResultNotSaved =>
      'The Synthesia performance result was not saved.';

  @override
  String get synthesiaRetrySave => 'Retry save';

  @override
  String get synthesiaViewFullResult => 'View full result';

  @override
  String get synthesiaWhatToWorkOn => 'What to work on';

  @override
  String get synthesiaHowToImprove => 'How to improve';

  @override
  String get synthesiaNoRepeatedProblems =>
      'You did not have any repeated problems.';

  @override
  String synthesiaTroubleWithNoteTimes(String note, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You had trouble with $note $count times.',
      one: 'You had trouble with $note 1 time.',
    );
    return '$_temp0';
  }

  @override
  String synthesiaGroupsReleasedEarly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note groups had notes released too soon.',
      one: '1 note group had notes released too soon.',
    );
    return '$_temp0';
  }

  @override
  String synthesiaCorrectGroupsNeedReview(int correctCount, int reviewCount) {
    return '$correctCount note groups were correct, and $reviewCount need review.';
  }

  @override
  String get synthesiaWaitModeNotSaved =>
      'Wait Mode is unscored practice and is not saved.';

  @override
  String get synthesiaSuggestionPerfect =>
      'Great job! You played every part correctly. Repeat the piece with the same control.';

  @override
  String get synthesiaSuggestionAlmostPerfect =>
      'You were very close. Play it once more at the same speed and focus on the highlighted parts.';

  @override
  String synthesiaSuggestionDifficultNote(String note) {
    return 'You had trouble with $note. Practice finding that key slowly before replaying the whole piece.';
  }

  @override
  String get synthesiaSuggestionReleasedTooSoon =>
      'Some notes were released too soon. Keep each key held until enough of its falling note has been consumed.';

  @override
  String get synthesiaSuggestionMissedNotes =>
      'Some notes reached the line before you played them. Watch one note ahead and keep a steady beat.';

  @override
  String get synthesiaSuggestionPlayedLate =>
      'You often played after the beat. Look one note ahead so your fingers are ready sooner.';

  @override
  String get synthesiaSuggestionPlayedEarly =>
      'You often played before the beat. Count steadily and wait for each note to reach the line.';

  @override
  String get synthesiaSuggestionChordTiming =>
      'Some chord notes were pressed separately. Practice pressing every key in each chord together.';

  @override
  String get synthesiaSuggestionWrongNotes =>
      'Practice the difficult passage slowly and check each key before returning to full speed.';

  @override
  String get synthesiaSuggestionGeneralPractice =>
      'Play the difficult parts slowly a few times, then try the complete piece again.';

  @override
  String get synthesiaUntitledScore => 'Untitled score';

  @override
  String get synthesiaPreparing => 'Preparing Synthesia...';

  @override
  String get synthesiaScorePreparationFailed =>
      'The score could not be prepared.';

  @override
  String get synthesiaStartPerformance => 'Start Performance';

  @override
  String get synthesiaStartWaitMode => 'Start Wait Mode';

  @override
  String get synthesiaWait => 'Wait';

  @override
  String get synthesiaPerformance => 'Performance';

  @override
  String get synthesiaControls => 'Controls';

  @override
  String get synthesiaLoadingMp3Preview => 'Loading MP3 preview';

  @override
  String get synthesiaListeningMp3Preview => 'Listening to MP3 preview';

  @override
  String get synthesiaPracticeInterrupted => 'Practice interrupted';

  @override
  String get synthesiaPlayHighlightedNoteOrChord =>
      'Play the highlighted note or chord';

  @override
  String get synthesiaReady => 'Ready';

  @override
  String get synthesiaFollowFallingNotes => 'Follow the falling notes';

  @override
  String get synthesiaMidiOffline => 'MIDI offline';

  @override
  String get synthesiaCloseControls => 'Close controls';

  @override
  String get synthesiaMidiReconnectPrompt =>
      'MIDI keyboard not connected. Turn it on or reconnect it, then tap Connect MIDI to try again.';

  @override
  String get synthesiaListen => 'Listen';

  @override
  String get synthesiaConnected => 'Connected';

  @override
  String get synthesiaStart => 'Start';

  @override
  String get synthesiaRestart => 'Restart';

  @override
  String get synthesiaReleaseAllKeysToContinue =>
      'Release all keys to continue';

  @override
  String synthesiaPlayedNotes(String feedback, String notes) {
    return '$feedback · Played: $notes';
  }

  @override
  String get synthesiaNone => 'None';

  @override
  String synthesiaNoteGroupPosition(String time, int group) {
    return '$time · Note group $group';
  }

  @override
  String get synthesiaNoTimeLimitCompact => 'No time limit';

  @override
  String synthesiaTargetDuration(String duration) {
    return 'Target $duration';
  }

  @override
  String get synthesiaNoNotesAvailable => 'No notes available';

  @override
  String get synthesiaTooEarly => 'Too early';

  @override
  String get synthesiaTooLate => 'Too late';

  @override
  String get synthesiaWrongNote => 'Wrong note';

  @override
  String get synthesiaCompleteChord => 'Complete the chord';

  @override
  String get synthesiaChordNotesNotTogether => 'Chord notes were not together';

  @override
  String get synthesiaCorrectAfterMistake => 'Correct after mistake';

  @override
  String get synthesiaCorrect => 'Correct';

  @override
  String get synthesiaReleasedTooSoon => 'Released too soon';

  @override
  String get synthesiaDurationComplete => 'Duration complete';

  @override
  String get synthesiaTimingMissed => 'Timing missed';

  @override
  String get synthesiaWrong => 'Wrong';

  @override
  String get synthesiaMissed => 'Missed';

  @override
  String get sightReadingWait => 'Wait';

  @override
  String get sightReadingPerformance => 'Performance';

  @override
  String get sightReadingControls => 'Controls';

  @override
  String get sightReadingPreparingProgress => 'Preparing progress';

  @override
  String get sightReadingPerformanceMode => 'Performance Mode';

  @override
  String get sightReadingWaitMode => 'Wait Mode';

  @override
  String get sightReadingPerformanceModeDescription =>
      'Press Start, then begin when you are ready by playing any MIDI key.';

  @override
  String get sightReadingWaitModeDescription =>
      'Practice at your own pace while learning how long to hold each note.';

  @override
  String get sightReadingPerformanceDetailNoPause =>
      'The score does not pause when a note is missed.';

  @override
  String get sightReadingPerformanceDetailEvaluation =>
      'SoundSight checks the notes you play and when you play them.';

  @override
  String get sightReadingPerformanceDetailFirstKey =>
      'Your first key starts the timeline and is evaluated, whether it is correct or wrong.';

  @override
  String get sightReadingWaitDetailNoTimeLimit =>
      'There is no time limit while you practice.';

  @override
  String get sightReadingWaitDetailHoldLength =>
      'Hold each key for its written length, then release it when prompted.';

  @override
  String get sightReadingWaitDetailContinuedNotes =>
      'Some notes continue across later notes; releasing early returns the cursor so you can retry.';

  @override
  String sightReadingSwitchToModeQuestion(String mode) {
    return 'Switch to $mode?';
  }

  @override
  String get sightReadingSwitchMode => 'Switch Mode';

  @override
  String get sightReadingConnectMidiKeyboard => 'Connect your MIDI keyboard';

  @override
  String get sightReadingPerformanceRequiresMidi =>
      'Performance Mode needs your MIDI keyboard to hear the notes you play. Connect it now, then press any key when you are ready to begin.';

  @override
  String get sightReadingWaitRequiresMidi =>
      'Wait Mode needs your MIDI keyboard to hear each note and move the cursor forward.';

  @override
  String get sightReadingConnectMidi => 'Connect MIDI';

  @override
  String get sightReadingStartPerformance => 'Start Performance';

  @override
  String sightReadingPlayedNotes(String feedback, String notes) {
    return '$feedback · Played: $notes';
  }

  @override
  String sightReadingHintPlay(String notes) {
    return 'Hint: play $notes';
  }

  @override
  String get sightReadingPreparingScore => 'Preparing your score';

  @override
  String get sightReadingLoadingNotationTimingAudio =>
      'Loading notation, timing, and audio...';

  @override
  String get sightReadingCouldNotPrepareScore => 'Could not prepare this score';

  @override
  String get sightReadingUnknownLoadError =>
      'An unknown score-loading problem occurred.';

  @override
  String get sightReadingTryAgain => 'Try Again';

  @override
  String get sightReadingPressAnyMidiKey => 'Press any MIDI key to begin';

  @override
  String get sightReadingNone => 'None';

  @override
  String get sightReadingWaitingEllipsis => 'Waiting...';

  @override
  String sightReadingPlayedWithHint(String playedNotes, String expectedNotes) {
    return 'Played: $playedNotes · Hint: play $expectedNotes';
  }

  @override
  String sightReadingPlayed(String notes) {
    return 'Played: $notes';
  }

  @override
  String get sightReadingCloseControls => 'Close controls';

  @override
  String get sightReadingMidiReconnectPrompt =>
      'MIDI keyboard not connected. Turn it on or reconnect it, then tap Connect MIDI to try again.';

  @override
  String get sightReadingListen => 'Listen';

  @override
  String get sightReadingFollowCursor => 'Follow the moving cursor';

  @override
  String get sightReadingStartWhenMidiReady =>
      'Start when your MIDI keyboard is ready';

  @override
  String get sightReadingPlaying => 'Playing';

  @override
  String get sightReadingWaiting => 'Waiting';

  @override
  String get sightReadingStart => 'Start';

  @override
  String get sightReadingHoldUntilCursor => 'Hold until the cursor arrives';

  @override
  String get sightReadingComposition => 'Composition';

  @override
  String get sightReadingMusicSheet => 'Music Sheet';

  @override
  String get sightReadingNoTimeLimit => 'No time limit';

  @override
  String get sightReadingReadingTimeline => 'Reading timeline...';

  @override
  String get sightReadingTimelineUnavailable => 'Timeline unavailable';

  @override
  String sightReadingTargetDuration(String duration) {
    return 'Target $duration';
  }

  @override
  String get sightReadingPressAnyKeyToStart => 'Press any key to start';

  @override
  String get sightReadingConnected => 'Connected';

  @override
  String get sightReadingSearching => 'Searching';

  @override
  String get sightReadingConnecting => 'Connecting';

  @override
  String sightReadingConnectedDevice(String device) {
    return 'Connected: $device';
  }

  @override
  String get sightReadingSearchingEllipsis => 'Searching...';

  @override
  String get sightReadingConnectingEllipsis => 'Connecting...';

  @override
  String get sightReadingNoDeviceDetected => 'No device detected';

  @override
  String get sightReadingConnectionFailed => 'Connection failed';

  @override
  String get sightReadingNotConnected => 'Not connected';

  @override
  String get sightReadingNoMp3Preview => 'This score has no audio preview.';

  @override
  String get sightReadingPlaybackFailed =>
      'The score preview could not be played.';

  @override
  String get sightReadingMusicXmlMissing =>
      'The sheet music for this exercise is not available.';

  @override
  String get sightReadingMusicXmlDownloadFailed =>
      'The sheet music could not be loaded. Please try again.';

  @override
  String get sightReadingScoreLoadFailed => 'The score could not be loaded.';

  @override
  String get sightReadingScorePreparationFailed =>
      'This sight-reading exercise could not be prepared.';

  @override
  String get sightReadingMidiFileMissing =>
      'The notes for this challenge are not available.';

  @override
  String get sightReadingMidiTimelineUnavailable =>
      'The notes for this challenge could not be loaded.';

  @override
  String get sightReadingUntitledScore => 'Untitled score';

  @override
  String get sightReadingReady => 'Ready';

  @override
  String get sightReadingWaitingForMidi => 'Preparing notes';

  @override
  String get sightReadingPlayOnTime => 'Play on time';

  @override
  String get sightReadingMissed => 'Missed';

  @override
  String get sightReadingWrongNote => 'Wrong note';

  @override
  String get sightReadingCompleteChord => 'Complete the chord';

  @override
  String get sightReadingChordNotesNotTogether =>
      'Chord notes were not together';

  @override
  String get sightReadingCorrectAfterMistake => 'Correct after mistake';

  @override
  String get sightReadingCorrectNotesKeepHolding =>
      'Correct notes—keep holding';

  @override
  String get sightReadingCorrect => 'Correct';

  @override
  String get sightReadingReleasedTooSoon => 'Released too soon';

  @override
  String get sightReadingTooEarly => 'Too early';

  @override
  String get sightReadingTooLate => 'Too late';

  @override
  String get sightReadingWrong => 'Wrong';

  @override
  String get sightReadingKeepPlaying => 'Keep playing';

  @override
  String get sightReadingDurationComplete => 'Duration complete';

  @override
  String get sightReadingCompleted => 'Completed';

  @override
  String sightReadingKeepHolding(int percentage) {
    return 'Keep holding · $percentage%';
  }

  @override
  String sightReadingReleaseBeforePlayingAgain(String note) {
    return 'Release $note before playing it again';
  }

  @override
  String sightReadingReleaseHeldTooLong(String notes) {
    return 'Release $notes—held too long';
  }

  @override
  String sightReadingNoteHeldTooLong(String note) {
    return '$note was held too long';
  }

  @override
  String sightReadingNoteReleasedTooSoon(String note) {
    return '$note was released too soon';
  }

  @override
  String sightReadingHoldWhilePlayingNext(String notes) {
    return 'Hold $notes while playing the next notes';
  }

  @override
  String sightReadingHoldWhilePlaying(String heldNotes, String expectedNotes) {
    return 'Hold $heldNotes while playing $expectedNotes';
  }

  @override
  String sightReadingReleaseNotes(String notes) {
    return 'Release $notes';
  }

  @override
  String get sightReadingReleasedContinue =>
      'Released—continue with the highlighted note';

  @override
  String get sightReadingTryAgainHoldUntilCursor =>
      'Try again—hold until the cursor reaches the next note';

  @override
  String get sightReadingWaitModeNoXp => 'Wait Mode does not award XP.';

  @override
  String get sightReadingLessonNoXp => 'This lesson does not award XP.';

  @override
  String get sightReadingNoXpImperfect =>
      'No XP awarded. Complete Performance Mode without mistakes.';

  @override
  String get sightReadingProgressSaveFailed =>
      'Progress could not be saved. Please try again.';

  @override
  String get sightReadingAlreadyCompleted =>
      'Already completed. XP is only awarded once.';

  @override
  String get sightReadingRetryRequired => 'Retry Required';

  @override
  String get sightReadingRetryRequiredDescription =>
      'A hint was shown during this attempt. Please retry and complete the score without reaching five consecutive mistakes.';

  @override
  String get sightReadingPerfect => 'Perfect!';

  @override
  String get sightReadingPerfectDescription =>
      'You completed the score without any mistakes or hints.';

  @override
  String get sightReadingExerciseCompleted => 'Exercise Completed';

  @override
  String sightReadingCompletedWithMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You completed the score with $count mistakes. Review the detailed feedback below.',
      one:
          'You completed the score with 1 mistake. Review the detailed feedback below.',
    );
    return '$_temp0';
  }

  @override
  String sightReadingWaitCompletedWithMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You completed the score with $count mistakes, but you did not need a hint.',
      one:
          'You completed the score with 1 mistake, but you did not need a hint.',
    );
    return '$_temp0';
  }

  @override
  String get sightReadingCorrectOnTime => 'Correct on time';

  @override
  String get sightReadingWrongNotes => 'Wrong notes';

  @override
  String get sightReadingNotPlayed => 'Not played';

  @override
  String get sightReadingPlayedOnTime => 'Played on time';

  @override
  String get sightReadingMusicLength => 'Music length';

  @override
  String get sightReadingFirstTry => 'First try';

  @override
  String get sightReadingMistakes => 'Mistakes';

  @override
  String get sightReadingHintUsed => 'Hint used';

  @override
  String get sightReadingYes => 'Yes';

  @override
  String get sightReadingNo => 'No';

  @override
  String get sightReadingTime => 'Time';

  @override
  String get sightReadingNoLimit => 'No limit';

  @override
  String get sightReadingScoreLabel => 'SCORE';

  @override
  String get sightReadingWhatToWorkOn => 'What to work on';

  @override
  String get sightReadingHowToImprove => 'How to improve';

  @override
  String get sightReadingNoRepeatedProblems =>
      'You did not have any repeated problems.';

  @override
  String sightReadingClefDifficulty(
    String clef,
    int errorCount,
    int totalCount,
  ) {
    return '$clef was difficult in $errorCount of $totalCount note groups.';
  }

  @override
  String sightReadingTroubleWithNoteTimes(String note, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You had trouble with $note $count times.',
      one: 'You had trouble with $note 1 time.',
    );
    return '$_temp0';
  }

  @override
  String sightReadingWrongAndMissedGroups(int wrongCount, int missedCount) {
    return '$wrongCount note groups had wrong keys, and $missedCount were not played.';
  }

  @override
  String get sightReadingSavingResult => 'Saving this practice result...';

  @override
  String get sightReadingResultSaved => 'Practice result saved';

  @override
  String get sightReadingResultNotSaved => 'Result not saved';

  @override
  String get sightReadingRetrySave => 'Retry save';

  @override
  String get sightReadingViewFullResult => 'View full result';

  @override
  String get sightReadingTrebleClefDescription =>
      'Higher-note reading (treble clef)';

  @override
  String get sightReadingBassClefDescription =>
      'Lower-note reading (bass clef)';

  @override
  String get sightReadingUnknownClefDescription => 'One part of the score';

  @override
  String sightReadingOtherClefDescription(String clef) {
    return '$clef clef reading';
  }

  @override
  String get sightReadingSuggestionPerfect =>
      'Great job! You played every part correctly. Play it again and keep the same steady beat.';

  @override
  String get sightReadingSuggestionAlmostPerfect =>
      'You were very close. Play it again and focus on the parts that need more practice.';

  @override
  String get sightReadingSuggestionBassClef =>
      'The lower notes in the bass clef were difficult. Practice the left-hand part slowly by itself first.';

  @override
  String get sightReadingSuggestionTrebleClef =>
      'The higher notes in the treble clef were difficult. Practice the right-hand part slowly by itself first.';

  @override
  String sightReadingSuggestionOtherClef(String clef) {
    return 'The $clef clef was difficult. Practice that part slowly before playing the whole piece again.';
  }

  @override
  String sightReadingSuggestionDifficultNote(String note) {
    return 'You had trouble finding $note. Practice finding that key slowly, then play it with the notes beside it.';
  }

  @override
  String get sightReadingSuggestionReleasedTooSoon =>
      'Some notes were released too soon. Keep each key held until its full note value is finished.';

  @override
  String get sightReadingSuggestionMissedNotes =>
      'Some notes passed before you played them. Look one note ahead and count the beat aloud to get ready for each note.';

  @override
  String get sightReadingSuggestionPlayedLate =>
      'You often played after the beat. Look one note ahead so your fingers are ready when the beat arrives.';

  @override
  String get sightReadingSuggestionPlayedEarly =>
      'You often played before the beat. Count steadily and wait for the beat before pressing the key.';

  @override
  String get sightReadingSuggestionChordTiming =>
      'Some notes in a chord were pressed at different times. Practice pressing all the chord keys together, one hand at a time.';

  @override
  String get sightReadingSuggestionGeneralPractice =>
      'Play the difficult parts slowly a few times, then try the whole piece again at its normal speed.';

  @override
  String get arPracticePianoPractice => 'Piano practice';

  @override
  String get arPracticeConnectMidiPiano => 'Connect MIDI piano';

  @override
  String get arPracticeStopWarning =>
      'Stop returns to the ready screen so you can change modes. This unfinished attempt will not be saved.';

  @override
  String get arPracticeDisconnectedDescription =>
      'Practice has stopped so disconnected time and missed notes will not count against you.';

  @override
  String get arPracticeEndAttempt => 'End attempt';

  @override
  String get arPracticeReconnecting => 'Reconnecting...';

  @override
  String get arPracticeReconnect => 'Reconnect';

  @override
  String get arPracticeReconnectFailed =>
      'Could not reconnect. Check the cable and piano, then try again.';

  @override
  String arPracticeSwitchToModeQuestion(String mode) {
    return 'Switch to $mode?';
  }

  @override
  String get arPracticeWaitModeDescription =>
      'In Wait Mode, each falling note pauses at the hit line until you play the correct key or chord, hold it for the shown length, and release it. There is no timing pressure before you press the notes.\n\nSwitching modes will reset the current attempt.';

  @override
  String get arPracticePerformanceModeDescription =>
      'In Performance Mode, the falling notes continue moving with the song. Pitch, timing, and how long you hold each key are evaluated.\n\nSwitching modes will reset the current attempt.';

  @override
  String get arPracticeSwitchMode => 'Switch mode';

  @override
  String get arPracticeConnectionRestoredTryAgain =>
      'Connection restored—play this part again';

  @override
  String get arPracticeTryAgainFullLength =>
      'Try again—hold each key for its full note length';

  @override
  String get arPracticeSavingResult => 'Saving AR performance result...';

  @override
  String get arPracticeResultSaved => 'AR performance result saved';

  @override
  String get arPracticeResultNotSaved =>
      'The AR performance result was not saved.';

  @override
  String get practiceResultsTitle => 'Practice Results';

  @override
  String get practiceResultsDeleteAllTooltip => 'Delete all practice results';

  @override
  String get practiceResultsSignIn => 'Sign in to view practice results';

  @override
  String get practiceResultsSignInDescription =>
      'Completed Performance attempts will appear here.';

  @override
  String get practiceResultsLoadFailed => 'Results could not be loaded';

  @override
  String get practiceResultsCheckConnection =>
      'Check your connection and try again.';

  @override
  String get practiceResultsEmpty => 'No practice results yet';

  @override
  String get practiceResultsEmptyDescription =>
      'Complete a score in Performance Mode to create your first result.';

  @override
  String get practiceResultsSearchHint => 'Search by piece title';

  @override
  String get practiceResultsClearSearch => 'Clear search';

  @override
  String get practiceResultsAll => 'ALL';

  @override
  String get practiceResultsFilters => 'Filters';

  @override
  String get practiceResultsNoMatches => 'No matching results';

  @override
  String get practiceResultsNoMatchesDescription =>
      'Try changing your search or filters.';

  @override
  String get practiceResultsClearFilters => 'Clear Filters';

  @override
  String get practiceResultsFilterAndSort => 'Filter and sort';

  @override
  String get practiceResultsClearAll => 'Clear all';

  @override
  String get practiceResultsCloseFilters => 'Close filters';

  @override
  String get practiceResultsDate => 'Date';

  @override
  String get practiceResultsAccuracy => 'Accuracy';

  @override
  String get practiceResultsSource => 'Source';

  @override
  String get practiceResultsSortBy => 'Sort by';

  @override
  String get practiceResultsReset => 'Reset';

  @override
  String get practiceResultsApplyFilters => 'Apply Filters';

  @override
  String get practiceResultsAllTime => 'All time';

  @override
  String get practiceResultsToday => 'Today';

  @override
  String get practiceResultsLast7Days => 'Last 7 days';

  @override
  String get practiceResultsLast30Days => 'Last 30 days';

  @override
  String get practiceResultsAllScores => 'All scores';

  @override
  String get practiceResultsBelow75 => 'Below 75%';

  @override
  String get practiceResultsAllSources => 'All sources';

  @override
  String get practiceResultsMusicSheet => 'Music Sheet';

  @override
  String get practiceResultsLesson => 'Lesson';

  @override
  String get practiceResultsComposition => 'Composition';

  @override
  String get practiceResultsChallenge => 'Challenge';

  @override
  String get practiceResultsNewestFirst => 'Newest first';

  @override
  String get practiceResultsOldestFirst => 'Oldest first';

  @override
  String get practiceResultsHighestAccuracy => 'Highest accuracy';

  @override
  String get practiceResultsLowestAccuracy => 'Lowest accuracy';

  @override
  String get practiceResultsSightReading => 'SIGHT READING';

  @override
  String get practiceResultsSynthesia => 'SYNTHESIA';

  @override
  String get practiceResultsArPerformance => 'AR PERFORMANCE';

  @override
  String get practiceResultsGeneralSuggestion =>
      'Practice the difficult parts slowly, then play the piece again.';

  @override
  String practiceResultsCardMetadata(String source, String date, String score) {
    return '$source · $date · Score $score';
  }

  @override
  String practiceResultsWrongNotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wrong notes',
      one: '1 wrong note',
    );
    return '$_temp0';
  }

  @override
  String practiceResultsNotPlayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not played',
      one: '1 not played',
    );
    return '$_temp0';
  }

  @override
  String get practiceResultsDeleteQuestion => 'Delete practice result?';

  @override
  String practiceResultsDeleteDescription(String title) {
    return 'This removes the result for \"$title\" and its detailed note review. This cannot be undone.';
  }

  @override
  String get practiceResultsDeleteFailed =>
      'The practice result could not be deleted.';

  @override
  String get practiceResultsDeleteAllQuestion => 'Delete all practice results?';

  @override
  String get practiceResultsDeleteAllDescription =>
      'Every saved practice result and its detailed note review will be permanently deleted. This cannot be undone.';

  @override
  String get practiceResultsDeleteAll => 'Delete All';

  @override
  String get practiceResultsDeleteAllSuccess =>
      'All practice results were deleted.';

  @override
  String get practiceResultsDeleteAllFailed =>
      'Some practice results could not be deleted.';

  @override
  String get practiceResultsJustNow => 'Just now';

  @override
  String get practiceResultsPracticeHigherNotes => 'Practice higher notes';

  @override
  String get practiceResultsPracticeLowerNotes => 'Practice lower notes';

  @override
  String practiceResultsPracticeClef(String clef) {
    return 'Practice the $clef clef';
  }

  @override
  String get practiceResultTitle => 'Practice Result';

  @override
  String get practiceResultPerformance => 'Performance';

  @override
  String practiceResultSummaryMetadata(
    String source,
    String mode,
    String date,
  ) {
    return '$source · $mode · $date';
  }

  @override
  String practiceResultPlayedOnTimePercent(int percentage) {
    return '$percentage% played on time';
  }

  @override
  String get practiceResultCorrect => 'Correct';

  @override
  String get practiceResultWrongNotes => 'Wrong notes';

  @override
  String get practiceResultNotPlayed => 'Not played';

  @override
  String get practiceResultMusicLength => 'Music length';

  @override
  String get practiceResultYourTime => 'Your time';

  @override
  String get practiceResultWhatToWorkOn => 'What to work on';

  @override
  String get practiceResultHowEachClefWent => 'How each clef went';

  @override
  String practiceResultClefDifficulty(
    String clef,
    int errorCount,
    int totalCount,
  ) {
    return '$clef: $errorCount difficult out of $totalCount';
  }

  @override
  String get practiceResultDifficultNotes => 'Notes that were difficult';

  @override
  String get practiceResultNoDifficultNotes =>
      'No individual note caused repeated trouble.';

  @override
  String practiceResultNoteDifficulty(String note, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$note: difficult $count times',
      one: '$note: difficult 1 time',
    );
    return '$_temp0';
  }

  @override
  String get practiceResultOtherKeys => 'Other keys you pressed';

  @override
  String get practiceResultNoExtraKeys =>
      'You did not press any extra wrong keys.';

  @override
  String practiceResultKeyPressed(String note, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$note pressed $count times',
      one: '$note pressed 1 time',
    );
    return '$_temp0';
  }

  @override
  String get practiceResultHowToImprove => 'How to improve';

  @override
  String practiceResultNotesToReview(int count) {
    return 'Notes to review ($count)';
  }

  @override
  String get practiceResultReviewDescription =>
      'Only the parts that need more practice';

  @override
  String get practiceResultErrorLogFailed =>
      'The detailed error log could not be loaded.';

  @override
  String get practiceResultNoErrors =>
      'No errors were recorded for this attempt.';

  @override
  String get practiceResultNone => 'None';

  @override
  String practiceResultNoteGroup(int number) {
    return 'Note group $number';
  }

  @override
  String practiceResultNoteGroupMeasure(int number, String measure) {
    return 'Note group $number · Measure $measure';
  }

  @override
  String practiceResultIssueSummary(String issues, String clefs, String time) {
    return '$issues · $clefs · At $time';
  }

  @override
  String practiceResultExpectedAndPlayed(String expected, String played) {
    return 'The score showed: $expected   You played: $played';
  }

  @override
  String get practiceResultEventuallyMatched =>
      'You found the right notes after the first mistake.';

  @override
  String get practiceResultUnavailable =>
      'This practice result is unavailable.';

  @override
  String get practiceResultTrebleClef => 'Treble clef (higher notes)';

  @override
  String get practiceResultBassClef => 'Bass clef (lower notes)';

  @override
  String get practiceResultAltoClef => 'Alto clef';

  @override
  String get practiceResultTenorClef => 'Tenor clef';

  @override
  String get practiceResultPercussion => 'Percussion';

  @override
  String get practiceResultScoreSection => 'Score section';

  @override
  String get practiceResultNoCorrectNote =>
      'No correct note was played at this point.';

  @override
  String get practiceResultTimingOnBeat =>
      'Your timing was almost exactly on the beat.';

  @override
  String practiceResultBeforeBeat(String seconds) {
    return 'You played about $seconds seconds before the beat.';
  }

  @override
  String practiceResultAfterBeat(String seconds) {
    return 'You played about $seconds seconds after the beat.';
  }

  @override
  String get practiceResultIssueWrongNote => 'Different key played';

  @override
  String get practiceResultIssueEarly => 'Too early';

  @override
  String get practiceResultIssueLate => 'Too late';

  @override
  String get practiceResultIssueMissed => 'No note played';

  @override
  String get practiceResultIssueChordTiming => 'Chord notes not together';

  @override
  String get practiceResultIssueReleasedEarly => 'Released too soon';

  @override
  String get assessmentUnableToLoad =>
      'Unable to load the assessment. Please try again.';

  @override
  String get assessmentUnableToStart =>
      'Unable to start the assessment. Please try again.';

  @override
  String get assessmentUnableToContinue =>
      'Unable to continue the assessment. Please try again.';

  @override
  String get assessmentAcceptBeginnerQuestion => 'Accept Beginner level?';

  @override
  String get assessmentAcceptBeginnerDescription =>
      'Based on your answers, at least one required skill is at the Beginner level. Accepting will skip Notation Reading and Piano Execution. This result is permanent and cannot be attempted again.';

  @override
  String get assessmentReviewAnswers => 'Review Answers';

  @override
  String get assessmentAcceptBeginner => 'Accept Beginner';

  @override
  String get assessmentStartQuestion => 'Start assessment?';

  @override
  String get assessmentStartWarning =>
      'Your 72-hour deadline will begin immediately. You only receive one attempt. If it expires, your saved rank is kept, or Beginner is assigned if you have no rank yet.';

  @override
  String get start => 'Start';

  @override
  String get assessmentSkillAssessment => 'Skill assessment';

  @override
  String get assessmentInProgressTitle => 'Assessment in progress';

  @override
  String get assessmentCompletedTitle => 'Assessment completed';

  @override
  String get assessmentExpiredTitle => 'Assessment expired';

  @override
  String get assessmentSkillDescription =>
      'Complete the assessment to determine your SoundSight Level. Your 72-hour deadline begins only after you press Start.';

  @override
  String get assessmentActiveDescription =>
      'Your assessment has started. Continue before the deadline to receive your SoundSight Level.';

  @override
  String get assessmentCompleteDescription =>
      'Your assessment is complete. View your permanent SoundSight Level and section results.';

  @override
  String get assessmentExpiredFullDescription =>
      'The assessment was not completed within 72 hours and cannot be attempted again. Your saved rank is kept, or Beginner is assigned if you had no rank.';

  @override
  String get assessmentViewResults => 'View Results';

  @override
  String get assessmentContinueHome => 'Continue to Home';

  @override
  String get assessmentSkipForNow => 'Skip for Now';

  @override
  String get assessmentContinueLater => 'Continue Later';

  @override
  String get assessmentTimeRemaining => 'Time remaining';

  @override
  String assessmentDurationDays(int days, int hours, int minutes) {
    return '${days}d ${hours}h ${minutes}m';
  }

  @override
  String assessmentDurationHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String assessmentDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get assessmentBeforeYouBegin => 'Before you begin';

  @override
  String get assessmentReadCarefully =>
      'Please read the following information carefully.';

  @override
  String get assessmentImportantInformation => 'Important information';

  @override
  String get assessmentLevelExplanation =>
      'Your SoundSight Level measures your combined sheet-reading and piano-playing ability.';

  @override
  String get assessmentTimingExplanation =>
      'Piano timing becomes stricter at each level. Beginner notes may be played up to 500 ms early or late, Intermediate notes up to 350 ms, and Advanced notes up to 250 ms.';

  @override
  String get assessmentPassingExplanation =>
      'A notation level requires at least 4 of 6 correct answers in that tier. A piano level requires at least 70% correct note or chord groups. Higher levels also require passing every lower tier.';

  @override
  String get assessmentChordExplanation =>
      'For a chord to count as correct, all required keys must be pressed within 200 ms of one another and inside the level\'s timing window.';

  @override
  String get assessmentOneAttempt =>
      'You only receive one assessment attempt. An expired attempt cannot be restarted.';

  @override
  String get assessmentDeadlineExplanation =>
      'The assessment must be completed within 72 hours after it starts.';

  @override
  String get assessmentExpirationExplanation =>
      'If the assessment expires before completion, your saved rank is kept. Beginner is assigned if you have no rank yet.';

  @override
  String get assessmentLeaveExplanation =>
      'You may leave between sections and continue later while the assessment is still active.';

  @override
  String get assessmentPreparationExplanation =>
      'Prepare your MIDI keyboard, internet connection, and a quiet place before continuing.';

  @override
  String get assessmentNoTimeRemaining => 'No time remaining';

  @override
  String get assessmentContinue => 'Continue Assessment';

  @override
  String get returnAction => 'Return';

  @override
  String get assessmentBackgroundQuestions => 'Background Questions';

  @override
  String get assessmentExperienceHeading => 'Tell us about your experience';

  @override
  String get assessmentExperienceDescription =>
      'These answers help personalize your experience. If you are new to piano or have not learned sheet music, you may accept Beginner level and skip the remaining parts.';

  @override
  String get assessmentDeadlineContinues =>
      'Your assessment deadline continues while answering.';

  @override
  String get assessmentAnswerEveryQuestion =>
      'Please answer every question before continuing.';

  @override
  String get assessmentSaveAnswersFailed =>
      'Unable to save your answers. Please try again.';

  @override
  String get assessmentSelectOneAnswer => 'Select one answer.';

  @override
  String get assessmentQuestionPianoExperience =>
      'How long have you been playing the piano or keyboard?';

  @override
  String get assessmentQuestionSheetMusicExperience =>
      'How familiar are you with reading sheet music?';

  @override
  String get assessmentQuestionLearningMethod =>
      'How have you mainly learned piano?';

  @override
  String get assessmentQuestionPrimaryGoal =>
      'What is your main goal in SoundSight?';

  @override
  String get assessmentOptionNewToPiano => 'I am just starting';

  @override
  String get assessmentOptionUnderOneYear => 'Less than one year';

  @override
  String get assessmentOptionOneToThreeYears => 'One to three years';

  @override
  String get assessmentOptionMoreThanThreeYears => 'More than three years';

  @override
  String get assessmentOptionNotFamiliar => 'I have not learned sheet music';

  @override
  String get assessmentOptionBasicFamiliarity =>
      'I recognize a few notes and symbols';

  @override
  String get assessmentOptionModerateFamiliarity =>
      'I can read simple sheet music';

  @override
  String get assessmentOptionComfortable =>
      'I am comfortable reading sheet music';

  @override
  String get assessmentOptionNoFormalLearning =>
      'I have not started learning yet';

  @override
  String get assessmentOptionTeacher => 'With a piano teacher';

  @override
  String get assessmentOptionSelfTaught => 'Self-taught';

  @override
  String get assessmentOptionMixedLearning =>
      'A mixture of lessons and self-study';

  @override
  String get assessmentOptionLearnNotation =>
      'Learn how to read music notation';

  @override
  String get assessmentOptionImproveSightReading => 'Improve my sight-reading';

  @override
  String get assessmentOptionImproveCoordination =>
      'Improve my piano coordination';

  @override
  String get assessmentOptionTrackProgress =>
      'Understand and track my current ability';

  @override
  String get assessmentNotationReading => 'Notation Reading';

  @override
  String get assessmentNotationSemantics =>
      'Music notation for the current assessment question';

  @override
  String get assessmentAnswerEveryNotationQuestion =>
      'Answer every question before submitting.';

  @override
  String get assessmentPleaseAnswerEveryNotationQuestion =>
      'Please answer every notation question.';

  @override
  String get assessmentSaveNotationFailed =>
      'Unable to save your notation answers. Please try again.';

  @override
  String get previous => 'Previous';

  @override
  String get submit => 'Submit';

  @override
  String assessmentQuestionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String assessmentAnsweredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answered',
      one: '1 answered',
    );
    return '$_temp0';
  }

  @override
  String get assessmentNotationPromptNote => 'Which note is shown?';

  @override
  String get assessmentNotationPromptBeatValue =>
      'In 4/4 time, how many beats does this note receive?';

  @override
  String get assessmentNotationPromptTimeSignature =>
      'What does this time signature mean?';

  @override
  String get assessmentNotationPromptLedgerNote =>
      'Which ledger-line note is shown?';

  @override
  String get assessmentNotationPromptAccidental =>
      'Which note with an accidental is shown?';

  @override
  String get assessmentNotationPromptMajorKey =>
      'Which major key signature is shown?';

  @override
  String get assessmentNotationPromptIntervalSize =>
      'What is the size of the written interval?';

  @override
  String get assessmentNotationPromptUpperLedgerNote =>
      'Which upper ledger-line note is shown?';

  @override
  String get assessmentNotationPromptCompoundMeter =>
      'How is this compound meter normally felt?';

  @override
  String get assessmentNotationPromptWrittenInterval =>
      'What is the written interval?';

  @override
  String get assessmentNotationPromptRootChord =>
      'Which root-position chord is shown?';

  @override
  String get assessmentNotationPromptPassageBeats =>
      'How many quarter-note beats does this passage contain?';

  @override
  String get assessmentOptionHalfBeat => '1/2 beat';

  @override
  String get assessmentOptionOneBeat => '1 beat';

  @override
  String get assessmentOptionTwoBeats => '2 beats';

  @override
  String get assessmentOptionThreeBeats => '3 beats';

  @override
  String get assessmentOptionFourBeats => '4 beats';

  @override
  String get assessmentOptionFiveBeats => '5 beats';

  @override
  String get assessmentOptionTwoQuarterBeats =>
      'Two quarter-note beats per measure';

  @override
  String get assessmentOptionThreeQuarterBeats =>
      'Three quarter-note beats per measure';

  @override
  String get assessmentOptionFourQuarterBeats =>
      'Four quarter-note beats per measure';

  @override
  String get assessmentOptionFourEighthBeats =>
      'Four eighth-note beats per measure';

  @override
  String get assessmentOptionTwoDottedQuarterBeats =>
      'Two dotted-quarter beats';

  @override
  String get assessmentOptionSixQuarterBeats => 'Six quarter-note beats';

  @override
  String get assessmentOptionSecond => 'Second';

  @override
  String get assessmentOptionThird => 'Third';

  @override
  String get assessmentOptionFourth => 'Fourth';

  @override
  String get assessmentOptionFifth => 'Fifth';

  @override
  String get assessmentOptionMajorThird => 'Major third';

  @override
  String get assessmentOptionPerfectFourth => 'Perfect fourth';

  @override
  String get assessmentOptionPerfectFifth => 'Perfect fifth';

  @override
  String get assessmentOptionMajorSixth => 'Major sixth';

  @override
  String get assessmentPianoExecution => 'Piano Execution';

  @override
  String get assessmentMidiNotConnected => 'Not connected';

  @override
  String get assessmentMidiSearching => 'Searching...';

  @override
  String get assessmentMidiNotDetected => 'No MIDI device detected';

  @override
  String get assessmentMidiConnecting => 'Connecting...';

  @override
  String get assessmentMidiConnected => 'Connected';

  @override
  String assessmentMidiConnectedDevice(String deviceName) {
    return 'Connected: $deviceName';
  }

  @override
  String get assessmentMidiConnectionFailed => 'Connection failed';

  @override
  String get assessmentMidiConnectError =>
      'Unable to connect to the MIDI keyboard.';

  @override
  String get assessmentMidiDisconnected => 'MIDI keyboard disconnected';

  @override
  String get assessmentMidiInterrupted =>
      'The MIDI connection was removed. Reconnect and restart this task.';

  @override
  String get assessmentSavePianoFailed =>
      'Unable to save the piano results. Please try again.';

  @override
  String assessmentTaskProgress(int current, int total) {
    return 'Task $current of $total';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get assessmentKeysToPlay => 'Keys to play';

  @override
  String get assessmentWhenToPlay => 'When to play';

  @override
  String get assessmentMiddleCExplanation =>
      'C4 is Middle C. The number tells you the piano octave.';

  @override
  String assessmentTempoCountIn(int tempo, int count) {
    return '$tempo BPM • $count-beat count-in';
  }

  @override
  String get assessmentCountIn => 'Count-in';

  @override
  String assessmentWaitForGo(String keys) {
    return 'Wait. Play $keys when GO appears.';
  }

  @override
  String get assessmentTaskRecorded => 'Task recorded';

  @override
  String get assessmentStartTaskGuidance =>
      'Press Start Task when you are ready. Wait through the complete count-in, then play the first shown key or chord with GO. Each scored task can only be performed once in this session.';

  @override
  String get assessmentTaskComplete => 'Task complete';

  @override
  String assessmentBeatNumber(int number) {
    return 'Beat $number';
  }

  @override
  String assessmentPlayNow(String keys) {
    return 'Play now: $keys';
  }

  @override
  String get assessmentWaitingMidi => 'Waiting for MIDI input';

  @override
  String assessmentHeldKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keys currently held',
      one: '1 key currently held',
    );
    return '$_temp0';
  }

  @override
  String get assessmentGetReady => 'Get Ready';

  @override
  String get assessmentPerforming => 'Performing';

  @override
  String get assessmentSubmitPianoResults => 'Submit Piano Results';

  @override
  String get assessmentNextTask => 'Next Task';

  @override
  String get assessmentConnectMidi => 'Connect MIDI';

  @override
  String get assessmentStartTask => 'Start Task';

  @override
  String get assessmentTaskMiddleCTitle => 'Middle C';

  @override
  String get assessmentTaskMiddleCInstruction => 'Play C4, which is Middle C.';

  @override
  String get assessmentTaskMiddleCTiming => 'Play C4 once when GO appears.';

  @override
  String get assessmentTaskFiveFingerTitle => 'Five-finger pattern';

  @override
  String get assessmentTaskFiveFingerInstruction =>
      'Play C4, D4, E4, F4, and G4 upward.';

  @override
  String assessmentTaskNoteEveryClickTiming(String firstNote) {
    return 'Play $firstNote with GO, then play one note on every following click.';
  }

  @override
  String get assessmentTaskCMajorChordTitle => 'C major chord';

  @override
  String get assessmentTaskCMajorChordInstruction =>
      'Play C4, E4, and G4 together.';

  @override
  String get assessmentTaskChordGoTiming =>
      'Play the complete chord once when GO appears.';

  @override
  String get assessmentTaskCMajorScaleTitle => 'C major scale';

  @override
  String get assessmentTaskCMajorScaleInstruction =>
      'Play the C major scale upward from C4 to C5.';

  @override
  String get assessmentTaskCMajorArpeggioTitle => 'C major arpeggio';

  @override
  String get assessmentTaskCMajorArpeggioInstruction =>
      'Play C4, E4, G4, C5, G4, E4, and C4.';

  @override
  String get assessmentTaskChordProgressionTitle => 'Chord progression';

  @override
  String get assessmentTaskChordProgressionInstruction =>
      'Play C3-E3-G3, F3-A3-C4, G3-B3-D4, then C3-E3-G3.';

  @override
  String get assessmentTaskChordEverySecondClickTiming =>
      'Play the first chord with GO, then one chord every second click.';

  @override
  String get assessmentTaskTwoOctaveTitle => 'Two-octave scale';

  @override
  String get assessmentTaskTwoOctaveInstruction =>
      'Play the C major scale upward from C3 to C5.';

  @override
  String get assessmentTaskChordInversionsTitle => 'Chord inversions';

  @override
  String get assessmentTaskChordInversionsInstruction =>
      'Play C3-E3-G3, E3-G3-C4, G3-C4-E4, then C4-E4-G4.';

  @override
  String get assessmentTaskParallelScaleTitle => 'Parallel scale';

  @override
  String get assessmentTaskParallelScaleInstruction =>
      'Play C3-C4 through C4-C5 with both hands in parallel motion.';

  @override
  String get assessmentTaskParallelTiming =>
      'Play both C keys with GO, then play the next pair on every click.';

  @override
  String get assessmentReview => 'Assessment Review';

  @override
  String get assessmentApplyLevelFailed =>
      'Unable to apply your saved skill level. Please try again.';

  @override
  String get assessmentBeginnerShortcutSummary =>
      'Your background answers show that at least one required skill is entirely new to you. The scored sections were skipped and Beginner was assigned.';

  @override
  String get assessmentNotationSection => 'Notation reading';

  @override
  String get assessmentPianoSection => 'Piano execution';

  @override
  String assessmentCorrectScore(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String assessmentCorrectGroupsScore(int correct, int total) {
    return '$correct of $total correct groups';
  }

  @override
  String get assessmentFinalLevelExplanation =>
      'Your final level uses the lower of your notation and piano levels. Strength in one required skill cannot hide a weaker required skill.';

  @override
  String get assessmentYourLevel => 'Your SoundSight Level';

  @override
  String get assessmentNoSavedAnswer => 'No saved answer';

  @override
  String get assessmentBackgroundAnswers => 'Background answers';

  @override
  String get assessmentCorrect => 'Correct';

  @override
  String assessmentCorrectAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get assessmentNotationAnswers => 'Notation answers';

  @override
  String get assessmentNoSavedResult => 'No saved result';

  @override
  String assessmentPianoResultDetails(int wrong, int missed, int timing) {
    return '$wrong wrong, $missed missed, $timing timing mistakes';
  }

  @override
  String get assessmentPianoTaskResults => 'Piano task results';

  @override
  String get assessmentResultUnavailable =>
      'The assessment is complete, but its saved result details could not be displayed.';

  @override
  String get lessonSignInRequired => 'Sign in to open lessons.';

  @override
  String get lessonProgressLoadFailed =>
      'Lesson progress could not be loaded. Please try again.';

  @override
  String get lessonProgressSaveFailed =>
      'Lesson progress could not be saved. Please try again.';

  @override
  String lessonCompactProgress(int completed, int total) {
    return '$completed/$total complete';
  }

  @override
  String get lessonAllStagesComplete => 'All stages complete';

  @override
  String lessonStageProgress(int current, int total) {
    return 'Stage $current of $total';
  }

  @override
  String lessonStagesCompleted(int completed, int total) {
    return '$completed of $total stages completed';
  }

  @override
  String lessonSavingStageProgress(int stage) {
    return 'Saving Stage $stage progress...';
  }

  @override
  String lessonStageProgressNotSaved(int stage) {
    return 'Stage $stage passed, but progress was not saved.';
  }

  @override
  String get lessonVideoAndQuiz => 'Video + quiz';

  @override
  String get lessonPianoPerformance => 'Piano performance';

  @override
  String get lessonCompleted => 'Completed';

  @override
  String get lessonCurrent => 'Current';

  @override
  String get lessonLocked => 'Locked';

  @override
  String get lessonReplay => 'Replay';

  @override
  String lessonStageAndStatus(int stage, String status) {
    return 'STAGE $stage  /  $status';
  }

  @override
  String lessonStageLabel(int stage) {
    return 'Stage $stage';
  }

  @override
  String lessonFinishStageToUnlock(int stage) {
    return 'Finish Stage $stage to unlock this stage.';
  }

  @override
  String get lessonRankMilestone => 'Rank milestone';

  @override
  String lessonStageReplayComplete(int stage) {
    return 'Stage $stage replay complete.';
  }

  @override
  String get lessonAllStagesCompleteMessage => 'All stages complete!';

  @override
  String lessonStageUnlocked(int stage) {
    return 'Stage $stage unlocked!';
  }

  @override
  String get lessonAdvancedRankWillNotLower =>
      'You already have the Advanced rank. Completing this stage will not lower it.';

  @override
  String get lessonIntermediateRankKept =>
      'You already have the Intermediate rank. Completing this stage will keep it.';

  @override
  String get lessonIntermediateAwardedFirstCompletion =>
      'The Intermediate promotion is awarded on the first completion of this stage.';

  @override
  String get lessonPerfectRunPromotesIntermediate =>
      'A perfect Performance run promotes you to Intermediate once your progress is saved.';

  @override
  String get lessonAdvancedRankKept =>
      'You already have the Advanced rank. Completing this stage will keep it.';

  @override
  String get lessonAdvancedAwardedFirstCompletion =>
      'The Advanced promotion is awarded on the first completion of this stage.';

  @override
  String get lessonPerfectRunPromotesAdvanced =>
      'A perfect Performance run in this final stage promotes you to Advanced once your progress is saved.';

  @override
  String lessonStageSemantics(
    int stage,
    String title,
    String activity,
    String status,
  ) {
    return 'Stage $stage, $title, $activity, $status';
  }

  @override
  String lessonNumberTitle(int number, String title) {
    return 'Lesson $number: $title';
  }

  @override
  String get lessonStage1ShortTitle => 'The Canvas';

  @override
  String get lessonStage2ShortTitle => 'The Grand Staff';

  @override
  String get lessonStage3ShortTitle => 'Middle C';

  @override
  String get lessonStage4ShortTitle => 'Find and Play Middle C';

  @override
  String get lessonStage5ShortTitle => 'Musical Notes';

  @override
  String get lessonStage6ShortTitle => 'Play Twinkle Twinkle';

  @override
  String get lessonStage7ShortTitle => 'Finger Numbers';

  @override
  String get lessonStage8ShortTitle => 'Accidentals';

  @override
  String get lessonStage9ShortTitle => 'Play Für Elise';

  @override
  String get lessonStage10ShortTitle => 'Time Signatures';

  @override
  String get lessonStage11ShortTitle => 'Sense of Time';

  @override
  String get lessonStage11Title => 'Time Signature Performance Test';

  @override
  String get lessonStage12ShortTitle => 'Chords';

  @override
  String get lessonStage13ShortTitle => 'Major and Minor Scales';

  @override
  String get lessonStage14ShortTitle => 'Play the C Minor Scale';

  @override
  String get lessonStage15ShortTitle => 'Nashville Number System';

  @override
  String get lessonStage16ShortTitle => 'Play a Song';

  @override
  String get lessonWatchThenQuiz =>
      'Watch the lesson video, then take the quiz to review it.';

  @override
  String get lessonOpenScoreAndPlay =>
      'Open the sheet music, connect your piano, and play the notes shown.';

  @override
  String lessonWatchTopicVideo(String topic) {
    return 'Watch the lesson video about $topic.';
  }

  @override
  String get lessonPlayWithMovingCursor =>
      'Connect your piano and play the score in time with its moving cursor.';

  @override
  String get lessonWatchViewPdfAndQuiz =>
      'Watch the lesson, view the chord cheat sheet, and take the quiz.';

  @override
  String get lessonConnectAndPlayScore =>
      'Connect your piano and play the notes shown on the score.';

  @override
  String get lessonSightReadingChallenge => 'Sight Reading Challenge';

  @override
  String get lessonSightReadingChallengeDescription =>
      'Connect your piano and play the score';

  @override
  String get lessonVideoLesson => 'Video lesson';

  @override
  String get lessonQuestions => 'Lesson questions';

  @override
  String get lessonSheetMusic => 'Sheet music';

  @override
  String get lessonCompressedMusicXmlScore => 'Practice sheet';

  @override
  String get lessonSightReadingScore => 'Sight-reading score';

  @override
  String get lessonFile => 'Lesson file';

  @override
  String get lessonChordCheatSheet => 'Chord cheat sheet';

  @override
  String get lessonQuiz => 'Lesson quiz';

  @override
  String lessonStageQuizTitle(int stage) {
    return 'Stage $stage Quiz';
  }

  @override
  String get lessonOpenFromVideoPlayer =>
      'Open this lesson from the video player.';

  @override
  String get lessonQuizLoadFailed => 'This lesson quiz could not be loaded.';

  @override
  String get lessonPdfLoadFailed => 'This lesson PDF could not be loaded.';

  @override
  String get lessonSightReadingFilesRequired =>
      'The music for this sight-reading lesson is not available.';

  @override
  String get lessonFileEmpty => 'This lesson file is empty.';

  @override
  String lessonQuestionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get lessonQuizComplete => 'Quiz complete';

  @override
  String lessonQuizScore(int correct, int total) {
    return 'Your score: $correct/$total';
  }

  @override
  String get lessonQuizPerfect =>
      'Perfect score! The next stage will unlock after progress is saved.';

  @override
  String get lessonQuizRetryGuidance =>
      'Review your answers below. Retry with the questions in a new order for a perfect score.';

  @override
  String get lessonBackToStages => 'Back to stages';

  @override
  String lessonYourAnswer(String answer) {
    return 'Your answer: $answer';
  }

  @override
  String get lessonNoAnswer => 'No answer';

  @override
  String lessonCorrectAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get lessonVideoLoadFailed => 'The lesson video could not be loaded.';

  @override
  String get lessonPauseVideo => 'Pause video';

  @override
  String get lessonPlayVideo => 'Play video';

  @override
  String get lessonBackToPractice => 'Back to Practice';

  @override
  String get lessonStartQuiz => 'Start Quiz';

  @override
  String get lessonViewPdf => 'View PDF';

  @override
  String get uploadAudio => 'Upload MP3';

  @override
  String get uploadAudioDescription =>
      'Choose one MP3 recording to preview and save.';

  @override
  String get uploadVideo => 'Upload MP4';

  @override
  String get uploadVideoDescription =>
      'Choose one MP4, up to 150 MB and 5 minutes.';

  @override
  String get selectedVideoFile => 'Selected video · 1 file';

  @override
  String get videoAudioOnlyNote =>
      'Only the audio will be saved. The video stays on your phone. Swipe right to remove it.';

  @override
  String get videoUnsupported => 'Choose an MP4 file.';

  @override
  String get videoEmpty => 'The selected video is empty.';

  @override
  String get videoTooLarge => 'Choose an MP4 of 150 MB or less.';

  @override
  String get videoTooLong => 'Choose a video no longer than 5 minutes.';

  @override
  String get videoNoAudio => 'This video has no audio to convert.';

  @override
  String get videoUnreadable =>
      'This video could not be opened. Try another MP4.';

  @override
  String get videoPreparationFailed =>
      'The audio could not be prepared from this video. Please try again.';

  @override
  String get preparingAudio => 'Preparing audio...';

  @override
  String get removeSelectedFileBeforeSwitch =>
      'Remove the selected file before choosing another method.';

  @override
  String get recordingNoiseReminder =>
      'Use a clear piano recording with little background noise. Noisy MP3 or MP4 files may produce missing or incorrect notes in the converted sheet.';

  @override
  String get selectedAudioFile => 'Selected audio · 1 file';

  @override
  String get audioOnlyPreviewNote => 'Swipe right to remove this MP3.';

  @override
  String get saveAudio => 'Save Audio';

  @override
  String get audioSaved => 'Audio saved';

  @override
  String get audioSavedDescription =>
      'Your recording is saved in Music Sheets and ready to play.';

  @override
  String get audioUnsupported => 'Choose an MP3 file.';

  @override
  String get audioEmpty => 'The selected file is empty.';

  @override
  String get audioTooLarge => 'Choose a file of 95 MB or less.';

  @override
  String get audioTooLong => 'Choose a recording no longer than 5 minutes.';

  @override
  String get audioUnreadable =>
      'This recording could not be opened. Try another file.';

  @override
  String get audioSaveFailed =>
      'The recording could not be saved. Please try again.';

  @override
  String get removeAudioBeforeOtherSource =>
      'Remove the audio file before choosing PDF or photos.';

  @override
  String get removeSheetsBeforeAudio =>
      'Remove the PDF or photos before choosing audio.';

  @override
  String get audioFileType => 'Audio';

  @override
  String get audioNoScoreYet =>
      'This recording has no generated sheet music yet.';

  @override
  String get audioConvertToMidi => 'Convert recording';

  @override
  String get audioMidiReady => 'Recording converted';

  @override
  String get audioMidiProcessing => 'Converting recording';

  @override
  String get audioMidiFailed => 'Could not convert recording';

  @override
  String get audioMidiStartDescription =>
      'SoundSight will turn this piano recording into playable sheet music.';

  @override
  String get audioMidiReadyDescription =>
      'Your sheet music is ready to view and play.';

  @override
  String get audioMidiFailedDescription =>
      'The recording could not be converted. You can try again.';

  @override
  String get audioMidiQuestion => 'Convert this recording?';

  @override
  String get audioReconvertQuestion => 'Convert this recording again?';

  @override
  String get audioReconvertDescription =>
      'SoundSight will make a new sheet from this recording. This may take a few minutes.';

  @override
  String get audioMidiConfirmDescription =>
      'SoundSight will turn this piano recording into playable sheet music. This may take a few minutes.';

  @override
  String get audioMidiLoadingDescription =>
      'You can leave this screen. We will notify you when it finishes.';

  @override
  String get audioMidiSuccessDescription =>
      'Your sheet music is ready to view and play.';

  @override
  String get audioWaitBeforeDelete =>
      'Wait for the recording to finish converting before deleting it.';

  @override
  String get backendServiceUnavailable =>
      'The service is currently unavailable. Please try again later.';

  @override
  String get jobSubmissionUnconfirmedTitle => 'Couldn\'t confirm your request';

  @override
  String get jobCancellingTitle => 'Cancelling...';

  @override
  String get jobSubmittingTitle => 'Sending request';

  @override
  String get jobSubmittingDescription => 'Sending your request. Please wait.';

  @override
  String get jobQueuedTitle => 'Waiting to start';

  @override
  String get jobProcessingTitle => 'Preparing your music';

  @override
  String get jobFailedTitle => 'Couldn\'t finish';

  @override
  String get jobFailedDescription =>
      'Your original music and any earlier results are safe. You can try again.';

  @override
  String get jobLeaveScreen =>
      'You can leave this screen. We will notify you when it finishes.';

  @override
  String get jobCancelQueued => 'Cancel before it starts';

  @override
  String get jobAlreadyActive =>
      'This music is already waiting or being prepared. Please wait for it to finish.';

  @override
  String get jobUpdateRequired => 'Update SoundSight before trying again.';

  @override
  String get jobQueueFull =>
      'We\'re busy, or you already have two requests in progress. Please try again later.';

  @override
  String get jobWorkerUnavailable =>
      'The service is currently unavailable. Your saved music is safe. Please try again later.';

  @override
  String get jobSubmissionUnconfirmed =>
      'We couldn\'t confirm whether your request started. Check your music before trying again.';

  @override
  String get jobSavedNotQueued =>
      'Composition saved. We couldn\'t start preparing your music. Please try again.';

  @override
  String get jobAccepted =>
      'Your request is received. You can keep using the app while you wait.';

  @override
  String get jobCompletedTitle => 'Your result is ready';

  @override
  String get jobFailedNotification =>
      'We couldn\'t finish preparing your music. Open it to try again.';

  @override
  String get jobOpen => 'Open';

  @override
  String get jobItemUnavailable =>
      'We couldn\'t find this music in your account. It may have been deleted.';

  @override
  String get jobItemLocked =>
      'You can edit or delete this music after the current request finishes or is cancelled.';

  @override
  String get performanceVideoQuestion =>
      'Would you like to save your performance video?';

  @override
  String get performanceVideoPreparing => 'Preparing your recording…';

  @override
  String get performanceVideoUnavailable =>
      'No video is available for this performance. Your results are unaffected.';

  @override
  String get performanceVideoPreviewFailed =>
      'The preview could not be loaded. You can still save the video.';

  @override
  String get performanceVideoSaved => 'Video saved.';

  @override
  String get performanceVideoSaving => 'Saving video…';

  @override
  String get performanceVideoDiscardNotice =>
      'Unsaved recordings are deleted when you leave these results or retry.';

  @override
  String get performanceVideoPlay => 'Play recording';

  @override
  String get performanceVideoMute => 'Mute recording';

  @override
  String get performanceVideoUnmute => 'Unmute recording';

  @override
  String get helpHomeTitle => 'Home & navigation';

  @override
  String get helpManualCompositionTitle => 'Manual composition';

  @override
  String get helpManualCompositionDescription =>
      'Write, play, and save your own notes.';

  @override
  String get helpRecordingCompositionTitle => 'Recording composition';

  @override
  String get helpRecordingCompositionDescription =>
      'Record your piano playing to create a composition.';

  @override
  String get helpArPlayerTitle => 'AR player';

  @override
  String get helpArPlayerDescription =>
      'Follow notes aligned with your real piano keys.';

  @override
  String get helpCenterEnlargeScreenshot => 'View screenshot full screen';

  @override
  String get helpHomeDescription => 'Find your way around SoundSight.';

  @override
  String get helpHomeStep1Title => 'Start at Home';

  @override
  String get helpHomeStep1Description =>
      'See your progress and use Quick Actions to open your music, upload a sheet, or view your results.';

  @override
  String get helpHomeStep2Title => 'Open the side menu';

  @override
  String get helpHomeStep2Description =>
      'Tap the menu icon at the top left to find lessons, compositions, and your saved music.';

  @override
  String get helpHomeStep3Title => 'Make it yours';

  @override
  String get helpHomeStep3Description =>
      'Use the menu to change the language or switch between light and dark mode. Open Help whenever you need a guide.';

  @override
  String get helpMusicLibraryTitle => 'Music Library';

  @override
  String get helpMusicLibraryDescription => 'Search for a song to learn.';

  @override
  String get helpMusicLibraryStep1Title => 'Find a song';

  @override
  String get helpMusicLibraryStep1Description =>
      'Tap the search icon on Home. Type a song title, or browse the available pieces.';

  @override
  String get helpMusicLibraryStep2Title => 'Look inside';

  @override
  String get helpMusicLibraryStep2Description =>
      'Select a song to view its music pages. Tap Play and choose how you want to practice.';

  @override
  String get helpUploadTitle => 'Upload a music sheet';

  @override
  String get helpUploadDescription => 'Add a PDF, photo, or piano recording.';

  @override
  String get helpUploadStep1Title => 'Choose your source';

  @override
  String get helpUploadStep1Description =>
      'Open Upload Sheet from the menu, or tap the plus sign in My Music Sheets. Choose a PDF, take photos, or select a piano recording.';

  @override
  String get helpUploadStep2Title => 'Check your selection';

  @override
  String get helpUploadStep2Description =>
      'Preview each page or listen to your recording. Use clear, well-lit photos with all the notes visible.';

  @override
  String get helpUploadStep3Title => 'Save your music';

  @override
  String get helpUploadStep3Description =>
      'Tap Save Sheet or Save Audio, enter a title, and wait for confirmation. Your upload appears in My Music Sheets.';

  @override
  String get helpMusicSheetsTitle => 'My Music Sheets';

  @override
  String get helpMusicSheetsDescription =>
      'Open and manage your uploaded music.';

  @override
  String get helpMusicSheetsStep1Title => 'Your music collection';

  @override
  String get helpMusicSheetsStep1Description =>
      'Open My Music Sheets to see your uploads, with the newest first. Tap a card to open it.';

  @override
  String get helpMusicSheetsStep2Title => 'Preview and process';

  @override
  String get helpMusicSheetsStep2Description =>
      'View the music pages or listen to the audio. Check the processing status and wait until your music is ready before practicing.';

  @override
  String get helpMusicSheetsStep3Title => 'Rename or remove a sheet';

  @override
  String get helpMusicSheetsStep3Description =>
      'Use the card menu to rename a sheet. Swipe right on a card to request deletion, then confirm your choice.';

  @override
  String get helpLessonsTitle => 'Lessons';

  @override
  String get helpLessonsDescription =>
      'Learn the basics, one lesson at a time.';

  @override
  String get helpLessonsStep1Title => 'Choose a lesson';

  @override
  String get helpLessonsStep1Description =>
      'Open Practice from the menu. Check your progress and select a lesson to see what you will learn.';

  @override
  String get helpLessonsStep2Title => 'Learn at your pace';

  @override
  String get helpLessonsStep2Description =>
      'Read the instructions and start when you are ready. You can pause a lesson video or watch a part again.';

  @override
  String get helpAssessmentTitle => 'Starting assessment';

  @override
  String get helpAssessmentDescription => 'Understand your starting level.';

  @override
  String get helpAssessmentStep1Title => 'Read before starting';

  @override
  String get helpAssessmentStep1Description =>
      'Open your assessment from your profile. Read the rules and prepare your piano before starting a timed attempt.';

  @override
  String get helpAssessmentStep2Title => 'Complete each section';

  @override
  String get helpAssessmentStep2Description =>
      'Follow the questions, note-reading tasks, and piano instructions. Watch the timer; opening Help does not pause an active assessment.';

  @override
  String get helpAssessmentStep3Title => 'Review your result';

  @override
  String get helpAssessmentStep3Description =>
      'Review your starting level and section results to see what to practice next.';

  @override
  String get helpSightReadingTitle => 'Sight Reading';

  @override
  String get helpSightReadingDescription =>
      'Practice reading notes on a music sheet.';

  @override
  String get helpSightReadingStep1Title => 'Choose your music';

  @override
  String get helpSightReadingStep1Description =>
      'Open a ready song, tap Play, and choose Sight Reading from the available practice modes.';

  @override
  String get helpSightReadingStep2Title => 'Follow the notes';

  @override
  String get helpSightReadingStep2Description =>
      'Follow the setup instructions on the practice screen. Read the notes on the sheet and play along on your piano.';

  @override
  String get helpSynthesiaTitle => 'Synthesia';

  @override
  String get helpSynthesiaDescription => 'Follow falling notes as you play.';

  @override
  String get helpSynthesiaStep1Title => 'Open Synthesia';

  @override
  String get helpSynthesiaStep1Description =>
      'Open a ready song, tap Play, and choose Synthesia from the available practice modes.';

  @override
  String get helpSynthesiaStep2Title => 'Play with the falling notes';

  @override
  String get helpSynthesiaStep2Description =>
      'Complete the setup shown on the screen. Follow the falling notes toward the keyboard and play the matching keys.';

  @override
  String get helpArTitle => 'AR piano setup';

  @override
  String get helpArDescription => 'Help the camera recognize your piano.';

  @override
  String get helpArStep1Title => 'Prepare your camera';

  @override
  String get helpArStep1Description =>
      'When using AR practice, follow the piano setup instructions. Allow camera access and keep the keyboard clearly in view.';

  @override
  String get helpArStep2Title => 'Keep your setup steady';

  @override
  String get helpArStep2Description =>
      'Keep your phone and piano in place while the app finds the keys. Set up again if you move either one.';

  @override
  String get helpPracticeResultsTitle => 'Practice results';

  @override
  String get helpPracticeResultsDescription =>
      'Review your scores and progress.';

  @override
  String get helpPracticeResultsStep1Title => 'Find a past session';

  @override
  String get helpPracticeResultsStep1Description =>
      'Open Practice Results from the menu. Use the available filters to find the song or session you want to review.';

  @override
  String get helpPracticeResultsStep2Title => 'See what to improve';

  @override
  String get helpPracticeResultsStep2Description =>
      'Tap a result to see its score, note breakdown, and practice suggestions.';

  @override
  String get helpCompositionsTitle => 'My Compositions';

  @override
  String get helpCompositionsDescription => 'Create and save your own music.';

  @override
  String get helpCompositionsStep1Title => 'Start a composition';

  @override
  String get helpCompositionsStep1Description =>
      'Open My Compositions and tap the plus sign. Name your song and choose how you want to create it.';

  @override
  String get helpCompositionsStep2Title => 'Add notes or record';

  @override
  String get helpCompositionsStep2Description =>
      'Add notes in the editor, or follow the recording instructions to capture your playing. Use playback to listen to your work.';

  @override
  String get helpCompositionsStep3Title => 'Keep your work';

  @override
  String get helpCompositionsStep3Description =>
      'Save your composition and wait for it to finish. Open it from your list to listen, edit, or share.';

  @override
  String get helpPublishedTitle => 'Published Compositions';

  @override
  String get helpPublishedDescription =>
      'Discover music shared by the community.';

  @override
  String get helpPublishedStep1Title => 'Explore shared music';

  @override
  String get helpPublishedStep1Description =>
      'Open Published Compositions. Sort the list and tap a song to see its creator and music pages.';

  @override
  String get helpPublishedStep2Title => 'Listen, like, and save';

  @override
  String get helpPublishedStep2Description =>
      'Use Play to listen, the heart to like a song, and the bookmark to save it. You can also leave a kind comment.';

  @override
  String get helpSavedTitle => 'Saved music';

  @override
  String get helpSavedDescription => 'Find your bookmarked compositions.';

  @override
  String get helpSavedStep1Title => 'Save a song you like';

  @override
  String get helpSavedStep1Description =>
      'In Published Compositions, tap a song’s bookmark to add it to your saved collection.';

  @override
  String get helpSavedStep2Title => 'Come back to your favorites';

  @override
  String get helpSavedStep2Description =>
      'Open Saved Sheets from the menu to find your saved songs. Tap a card to open it, or its bookmark to request removal.';

  @override
  String get helpProfileTitle => 'Profile & preferences';

  @override
  String get helpProfileDescription =>
      'Manage your profile, language, and theme.';

  @override
  String get helpProfileStep1Title => 'Open your profile';

  @override
  String get helpProfileStep1Description =>
      'Tap your profile card at the top of the menu. View your progress, achievements, and starting assessment.';

  @override
  String get helpProfileStep2Title => 'Update your details';

  @override
  String get helpProfileStep2Description =>
      'Choose Edit to update your name or picture, then save your changes.';

  @override
  String get helpProfileStep3Title => 'Choose your preferences';

  @override
  String get helpProfileStep3Description =>
      'Change the language or light and dark theme in your preferences or the side menu. Help Center follows your selected theme.';

  @override
  String get helpCenterTitle => 'Help Center';

  @override
  String get helpCenterHeading => 'How can we help?';

  @override
  String get helpCenterIntroduction =>
      'Find a feature and learn at your own pace.';

  @override
  String get helpCenterSearchHint => 'Search features or topics';

  @override
  String get helpCenterClearSearch => 'Clear search';

  @override
  String get helpCenterBrowse => 'Explore features';

  @override
  String get helpCenterSearchResults => 'Search results';

  @override
  String get helpCenterEmptyTitle => 'No guides found';

  @override
  String get helpCenterEmptyBody =>
      'Try another search or choose a different category.';

  @override
  String get helpCenterReset => 'Show all guides';

  @override
  String get helpCenterPrevious => 'Previous';

  @override
  String get helpCenterNext => 'Next';

  @override
  String get helpCenterDone => 'Done';

  @override
  String get helpCenterClose => 'Close guide';

  @override
  String get helpCenterScreenshotPending => 'Guide screenshot coming soon';

  @override
  String get helpCenterScreenshotUnavailable =>
      'This image is unavailable. Follow the instructions below.';

  @override
  String helpCenterGuideCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guides',
      one: '1 guide',
    );
    return '$_temp0';
  }

  @override
  String helpCenterStepCount(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String helpCenterScreenshotLabel(String title) {
    return 'Guide screenshot: $title';
  }

  @override
  String get helpCategoryAll => 'All';

  @override
  String get helpCategoryGettingStarted => 'Getting started';

  @override
  String get helpCategoryMusicSheets => 'Music Sheets';

  @override
  String get helpCategoryPractice => 'Practice';

  @override
  String get helpCategoryCompositions => 'Compositions';

  @override
  String get helpCategoryAccount => 'Account';

  @override
  String get helpCenterGuidesTab => 'Guides';

  @override
  String get helpCenterContactTab => 'Contact Us';

  @override
  String get helpCenterContactHeading => 'Get in touch';

  @override
  String get helpCenterContactIntroduction =>
      'Have a question or need a hand with SoundSight? Message us on Facebook or send us an email.';

  @override
  String get helpCenterFacebook => 'Facebook';

  @override
  String get helpCenterGmail => 'Gmail';

  @override
  String get helpCenterContactOpenFailed =>
      'Could not open this contact option. Copy the details to reach us manually.';

  @override
  String get helpCenterContactCopied => 'Contact details copied.';

  @override
  String get helpCenterContactCopyFailed =>
      'Could not copy the contact details. Please try again.';

  @override
  String get playerTourScoreTitle => 'Read your music';

  @override
  String get playerTourScoreBody =>
      'Follow the highlighted position and cursor on the sheet. In Wait mode, hold the expected notes for their full length and release them when needed.';

  @override
  String get playerTourModesTitle => 'Choose a practice mode';

  @override
  String get playerTourModesBody =>
      'Wait mode lets you learn at your own pace. Performance mode follows a continuous timeline and evaluates your notes and timing. Choose a mode before starting.';

  @override
  String get playerTourControlsTitle => 'Your session controls';

  @override
  String get playerTourControlsBody =>
      'Open Controls to listen, connect your piano, and find the session actions. Tap Next to look inside together.';

  @override
  String get playerTourListenTitle => 'Listen before you play';

  @override
  String get playerTourListenBody =>
      'Use Listen to preview the music. Stop the preview before starting your own attempt.';

  @override
  String get playerTourMidiTitle => 'Connect your piano';

  @override
  String get playerTourMidiBody =>
      'Use this control to connect your MIDI piano. Check the connection status before you start. Finish this guide before connecting.';

  @override
  String get playerTourFeedbackTitle => 'Understand the feedback';

  @override
  String get playerTourFeedbackBody =>
      'This area shows your connection and playing feedback. During practice, use it to check the notes you played and what to try next.';

  @override
  String get playerTourSightStartTitle => 'Start when you are ready';

  @override
  String get playerTourSightStartBody =>
      'In Performance mode, tap Start and then play the first key to begin the timed attempt. In Wait mode, play the highlighted notes to advance. During Performance, Stop in the app bar resets the attempt.';

  @override
  String get playerTourSynthStartTitle => 'Start your session';

  @override
  String get playerTourSynthStartBody =>
      'After connecting your piano, tap Start for your chosen mode. During a session, use Stop to reset the attempt. Wait-mode timeline dragging lets you return to a part you want to practice.';

  @override
  String get playerTourNotesTitle => 'Follow the falling notes';

  @override
  String get playerTourNotesBody =>
      'Notes move toward the keyboard. Play each matching key as the note reaches it, and hold it for the length shown.';

  @override
  String get playerTourKeyboardTitle => 'Match the piano keys';

  @override
  String get playerTourKeyboardBody =>
      'This keyboard helps you match the music to your piano. Highlighted keys show the notes to play.';

  @override
  String get playerTourSessionTitle => 'Finish the guide, then play';

  @override
  String get playerTourSessionBody =>
      'Done closes these controls. Connect your piano and choose your mode before starting. Restart returns to the beginning. In Performance mode, Stop resets an unfinished attempt.';

  @override
  String get playerTourCameraTitle => 'Keep your piano in view';

  @override
  String get playerTourCameraBody =>
      'Show the whole keyboard in good light and keep the phone steady. Move objects away from the keys before detection starts.';

  @override
  String get playerTourCalibrationInstructionsTitle =>
      'Follow the setup instructions';

  @override
  String get playerTourCalibrationInstructionsBody =>
      'This area explains the current setup step. Adjust the keyboard area and follow the Middle C guide when asked. For a saved setup, align the saved shapes with your piano.';

  @override
  String get playerTourCalibrationActionsTitle => 'Review and save your setup';

  @override
  String get playerTourCalibrationActionsBody =>
      'Use the controls below the camera to confirm each step. Review the key outlines, then save or use the setup. Set up again if you move the piano or phone.';

  @override
  String get playerTourArOverlayTitle => 'Match the notes to your piano';

  @override
  String get playerTourArOverlayBody =>
      'The overlay lines up the music with your real keys. Keep the phone in the same position after setup.';

  @override
  String get playerTourArStartTitle => 'Begin AR practice';

  @override
  String get playerTourArStartBody =>
      'Connect your MIDI piano, choose Wait or Performance, and tap Start. Use Stop to reset the attempt. Keep your camera and piano steady while playing.';
}
