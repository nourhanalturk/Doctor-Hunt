import 'package:easy_localization/easy_localization.dart';

/// A class defined for strings in the app
class ManagerStrings {
  /// Config Strings
  static String get noRouteFound => tr('noRouteFound');

  static String get success => tr('success');
  static String get ok => tr('ok');
  static String get myChats => tr('myChats');
  static String get noChatsYet => tr('noChatsYet');

  static String get skip => tr('skip');
  static String get live => tr('live');

  static const String authException = "AuthException";
  static const String refreshFailed = "refreshing failed";
  static const String tokenExpired = "access token is expired";

  static String get unexpectedError => tr('unexpectedError');

  static String get youHaveToSelectATime => tr('youHaveToSelectATime');

  static String get networkError => tr('networkError');

  static String get profile => tr('profile');

  static String get setUpYourProfile => tr('setUpYourProfile');

  static String get updateYourProfile => tr('updateYourProfile');

  static String get dateOfBirth => tr('dateOfBirth');

  static String get question => tr('question');

  static String get noContent => tr('noContent');

  static String get second => tr('second');

  static String get score => tr('yourScore');

  static String get badRequest => tr('badRequest');

  static String get forbidden => tr('forbidden');

  static String get search => tr('search');

  static String get bookNow => tr('bookNow');

  static String get nextAvailable => tr('nextAvailable');

  static String get unAuthorized => tr('unAuthorized');

  static String get notFound => tr('notFound');

  static String get internalServerError => tr('internalServerError');

  static String get invalidEmptyName => tr('invalidEmptyName');

  static String get nameShouldNotContainNumbers =>
      tr('nameShouldNotContainNumbers');

  static String get invalidName => tr('invalidName');

  static String get connectTimeOut => tr('connectTimeOut');

  static String get cancel => tr('cancel');

  static String get receiveTimeOut => tr('receiveTimeOut');

  static String get sendTimeOut => tr('sendTimeOut');

  static String get cacheError => tr('cacheError');

  static String get noInternetConnection => tr('noInternetConnection');

  static String get unknown => tr('unknown');

  static String get sessionFinished => tr('sessionFinished');

  static String get invalidEmptyEmail => tr('invalidEmptyEmail');

  static String get invalidEmail => tr('invalidEmail');

  static String get doYouWantToChangeIt => tr('doYouWantToChangeIt');

  static String get invalidPasswordLength => tr('invalidEmptyPassword');

  static String get invalidPasswordUpper => tr('invalidPasswordUpper');

  static String get invalidPasswordSymbol => tr('invalidPasswordSymbol');

  static String get fullName => tr('fullName');

  static String get letsPlayQuiz => tr('letsPlayQuiz');

  static String get letsStartQuiz => tr('letsStartQuiz');

  static String get enterYourInformation => tr('enterYourInformation');

  /// Errors
  static String get sendMessageError => tr('failedToSendMessage');

  static String get timeoutError => tr('timeoutError');

  static String get serverResponseError => tr('failedToSendMessageTryAgain');

  /// Success
  static String get messageSent => tr('messageSentSuccessfully');

  /// General
  static String get serverResponse => tr('serverResponse');

  static String get retrySending => tr('retrySendingMessage');

  static String get tryAgain => tr('errorOccurred');

  static String get messageToInstructor => tr('messageToInstructor');

  static String get chatHere => tr('chatHere');

  static String get howDoYouWantToMessageTheInstructor =>
      tr('howDoYouWantToMessageTheInstructor');

  static String get messageViaWhatsapp => tr('messageViaWhatsapp');

  static String get messageViaInstagram => tr('messageViaInstagram');

  static String get messageViaEmail => tr('messageViaEmail');

  static String get doctorHunt => tr('doctorHunt');

  static String get findTrustedDoctor => tr('findTrustedDoctor');

  static String get chooseBestDoctor => tr('chooseBestDoctor');

  static String get easyAppointment => tr('easyAppointment');

  static String get defaultText => tr('defaultText');

  static String get getStarted => tr('getStarted');

  static String get email => tr('email');

  static String get login => tr('login');

  static String get doNotHaveAnAccount => tr('doNotHaveAnAccount');

  static String get joinUs => tr('joinUs');

  static String get forgotPassword => tr('forgotPassword');

  static String get password => tr('password');

  static String get welcomeBack => tr('welcomeBack');

  static String get youCanBookAppointments => tr('youCanBookAppointments');

  static String get google => tr('google');

  static String get facebook => tr('facebook');

  static String get passwordNotMatch => tr('passwordNotMatch');

  static String get invalidEmptyPhoneNumber => tr('invalidEmptyPhoneNumber');

  static String get invalidEmptyCode => tr('invalidEmptyCode');

  static String get invalidPhoneNumber => tr('invalidPhoneNumber');

  static String get notVerifiedEmail => tr('notVerifiedEmail');

  static String get invalidFullName => tr('invalidFullName');

  static String get invalidEmptyDateOfBirth => tr('invalidEmptyDateOfBirth');

  static String get invalidEmptyFullName => tr('invalidEmptyFullName');

  static String get signUp => tr('signUp');

  static String get iAgreeWithTheTerms => tr('iAgreeWithTheTerms');

  static String get joinUsToStartSearching => tr('joinUsToStartSearching');

  static String get haveAnAccount => tr('haveAnAccount');

  static String get yourName => tr('yourName');

  static String get keepGoing => tr('continue');

  static String get confirmPassword => tr('confirmPassword');

  static String get enterFourDigitCode => tr('enterFourDigitCode');

  static String get resetPassword => tr('resetPassword');

  static String get updatePassword => tr('updatePassword');

  static String get setTheNewPasswordForYourAccount =>
      tr('setTheNewPasswordForYourAccount');

  static String get enterFourDigitCodeThatYouReceive =>
      tr('enterFourDigitCodeThatYouReceive');

  static String get enterYourEmailForTheVerificationProcess =>
      tr('enterYourEmailForTheVerificationProcess');

  static String get hi => tr('hi');

  static String get findYourDoctor => tr('findYourDoctor');

  static String get otpSentSuccessfully => tr('otp_sent_successfully');

  static String get otpSendError => tr('otp_send_error');

  static String get failedToSendOtp => tr('failed_to_send_otp');

  static String get serverError => tr('server_error');

  static String get theCodeThatYouEnteredIsWrong =>
      tr('theCodeThatYouEnteredIsWrong');

  static String get liveDoctors => tr('liveDoctors');

  static String get popularDoctors => tr('popularDoctors');

  static String get featureDoctors => tr('featureDoctors');

  static String get dollarSign => tr('dollarSign');

  static String get byHour => tr('byHour');

  static String get amTomorrow => tr('amTomorrow');

  static String get views => tr('views');

  static String get yearsOfExperience => tr('yearsOfExperience');

  static String get doctorPatientStories => tr('doctorPatientStories');

  static String get running => tr('running');

  static String get ongoing => tr('ongoing');

  static String get patient => tr('patient');

  static String get services => tr('services');

  static String get doctorDetails => tr('doctorDetails');

  static String get emailVerificationLinkSent =>
      tr('emailVerificationLinkSent');

  static String get threeHundred => tr('300');

  static String get appointment => tr('appointment');

  static String get appointmentFor => tr('appointmentFor');

  static String get patientName => tr('patientName');

  static String get contactNumber => tr('contactNumber');

  static String get whoIsPatient => tr('whoIsThisPatient?');

  static String get add => tr('add');

  static String get next => tr('next');

  static String get thankYou => tr('thankYou');

  static String get yourAppointmentSuccessful =>
      tr('yourAppointmentSuccessful');

  static String get youBookAnAppointmentWith => tr('youBookAnAppointmentWith');

  static String get on => tr('on');

  static String get withDoctor => tr('with');

  static String get at => tr('at');

  static String get done => tr('done');

  static String get editYourAppointment => tr('editYourAppointment');

  static String get category => tr('category');

  static String get am => tr('am');

  static String get pm => tr('pm');

  static String get confirm => tr('confirm');

  static String get noAvailableTimeForTheDoctorToday =>
      tr('noAvailableTimeForTheDoctorToday');

  static String get failedToUpdateDoctorsAvailableTime =>
      tr('failedToUpdateDoctorsAvailableTime');

  static String get thereIsNoFavorites => tr('thereIsNoFavorites');

  static String get searchDoctors => tr('searchDoctors');

  static String get availableTime => tr('availableTime');

  static String get reminderMeBefore => tr('reminderMeBefore');

  static String get minit => tr('minit');

  static String get personalInformation => tr('personalInformation');

  static String get name => tr('name');

  static String get location => tr('location');

  static String get addAMedicalRecord => tr('addAMedicalRecord');

  static String get aDetailedHealthHistory => tr('aDetailedHealthHistory');

  static String get addARecord => tr('addARecord');

  static String get medicalRecords => tr('medicalRecords');

  static String get takeAPhoto => tr('takeAPhoto');

  static String get uploadFromGallery => tr('uploadFromGallery');

  static String get uploadFiles => tr('uploadFiles');

  static String get addMoreImages => tr('addMoreImages');

  static String get recordFor => tr('recordFor');

  static String get typeOfRecord => tr('typeOfRecord');

  static String get report => tr('report');

  static String get prescription => tr('prescription');

  static String get invoice => tr('invoice');

  static String get favoriteDoctors => tr('favoriteDoctors');

  static String get chats => tr('chats');

  static String get chatWith => tr('chatWith');

  static String get myDoctors => tr('myDoctors');

  static String get payments => tr('payments');

  static String get medicinesOrders => tr('medicinesOrders');

  static String get testBookings => tr('testBookings');

  static String get privacyAndPolicy => tr('privacyAndPolicy');

  static String get helpCenter => tr('helpCenter');

  static String get settings => tr('settings');

  static String get logOut => tr('logOut');

  static String get diseaseName => tr('diseaseName');

  static String get description => tr('description');

  static String get reportDate => tr('reportDate');

  static String get doctorName => tr('doctorName');

  static String get medicineNames => tr('medicineNames');

  static String get pleaseEnterADate => tr('pleaseEnterADate');

  static String get enterDateInDDMMYYYYFormat => tr('medicineNames');

  static String get uploadingImage => tr('uploadingImage');

  static String get failed => tr('failed');

  static String get yourRecordSuccessfullyAdded =>
      tr('yourRecordSuccessfullyAdded');

  static String get accountSettings => tr('accountSettings');

  static String get changePassword => tr('changePassword');

  static String get notifications => tr('notifications');

  static String get statistics => tr('statistics');

  static String get aboutUs => tr('aboutUs');

  static String get moreOptions => tr('moreOptions');

  static String get textMessages => tr('textMessages');

  static String get phoneCalls => tr('phoneCalls');

  static String get languages => tr('languages');

  static String get english => tr('english');

  static String get currency => tr('currency');

  static String get sUsd => tr('sUsd');

  static String get linkedAccounts => tr('linkedAccounts');

  static String get addAll => tr('addAll');

  static String get en => tr('en');

  static String get ar => tr('ar');

  static String get arabic => tr('arabic');

  static String get healthCheckups => tr('healthCheckups');

  static String get guideToMedicine => tr('guideToMedicine');

  static String get order => tr('order');

  static String get prescriptionRelatedIssues =>
      tr('prescriptionRelatedIssues');

  static String get orderStatus => tr('orderStatus');

  static String get orderDelivery => tr('orderDelivery');

  static String get paymentsAndRefunds => tr('paymentsAndRefunds');

  static String get orderReturns => tr('orderReturns');

  static String get getFullBodyHealthCheckups =>
      tr('getFullBodyHealthCheckups');

  static String get upTo45OffAndHealthcareBack =>
      tr('upTo45OffAndHealthcareBack');

  static String get freeHomeSamplePickup => tr('freeHomeSamplePickup');

  static String get practoAssociateLabs => tr('practoAssociateLabs');

  static String get eReportsIn24To72Hours => tr('eReportsIn24To72Hours');

  static String get freeFollowUpWithDoctor => tr('freeFollowUpWithDoctor');

  static String get recommendForYou => tr('recommendForYou');

  static String get advancedYoungIndianHealthCheckup =>
      tr('advancedYoungIndianHealthCheckup');

  static String get idealForAged21To40 => tr('idealForAged21To40');

  static String get testsIncluded => tr('testsIncluded');

  static String get originalPrice358 => tr('originalPrice358');

  static String get discountedPrice330With35Off =>
      tr('discountedPrice330With35Off');

  static String get healthCashbackTnC => tr('healthCashbackTnC');

  static String get appointmentBookedByYou => tr('appointmentBookedByYou');
  static String get noImageAttached => tr('noImageAttached');
  static String get areYouSureToLogOut => tr('areYouSureToLogOut');
  static String get newFullBodyHealthCheckupsAreAvailable =>
      tr('newFullBodyHealthCheckupsAreAvailable');
  static String get checkItNow => tr('checkItNow');
  static String get myProfile => tr('myProfile');
  static String get doctorHuntAppsPrivacyAndPolicy =>
      tr('doctorHuntAppsPrivacyAndPolicy');
  static String get updatedSuccessfully => tr('updatedSuccessfully');
  static String get hereWhereYouCanSeeAllYourBookingAppointments =>
      tr('hereWhereYouCanSeeAllYourBookingAppointments');
  static String get profileInfo => tr('profileInfo');
  static String get patientRecords => tr('patientRecords');
  static String get appointmentPending => tr('appointmentPending');
  static String get appointmentConfirmed => tr('appointmentConfirmed');

  static String get supportPending => tr('supportPending');

  static String get supportApproved => tr('supportApproved');

  static String get supportRejected => tr('supportRejected');

  static String get supportedConsultation => tr('supportedConsultation');

  static String get supportedAppointments => tr('supportedAppointments');

  static String get supportedDoctors => tr('supportedDoctors');

  static String get supportedBadge => tr('supportedBadge');
  static String get recommendationsForYou => tr('recommendationsForYou');
  static String get topRated => tr('topRated');

  // Patient feedbacks & reviews.
  static String get completedConsultations => tr('completedConsultations');
  static String get rateYourVisit => tr('rateYourVisit');
  static String get reviewSubmitted => tr('reviewSubmitted');
  static String get reviewDialogTitle => tr('reviewDialogTitle');
  static String get reviewDialogSubtitle => tr('reviewDialogSubtitle');
  static String get reviewCommentHint => tr('reviewCommentHint');
  static String get reviewSubmit => tr('reviewSubmit');
  static String get reviewThanks => tr('reviewThanks');
  static String get reviewAlreadySubmitted => tr('reviewAlreadySubmitted');
  static String get reviewOnlyForCompleted => tr('reviewOnlyForCompleted');
  static String get reviewNotAllowed => tr('reviewNotAllowed');
  static String get reviewAppointmentNotFound =>
      tr('reviewAppointmentNotFound');

  static String get chatWithYourDoctorsHere => tr('chatWithYourDoctorsHere');
  static String get myAppointments => tr('myAppointments');

  static String get noAppointmentsYet => tr('noAppointmentsYet');
  static String get bookYourFirstAppointment => tr('bookYourFirstAppointment');
  static String get findDoctors => tr('findDoctors');
  static String get upcomingAppointments => tr('upcomingAppointments');
  static String get viewDetails => tr('viewDetails');
  static String get favoriteDoctorsSubtitle => tr('favoriteDoctorsSubtitle');
  static String get doctors => tr('doctors');
  static String get myDoctorsSubtitle => tr('myDoctorsSubtitle');
  static String get noMyDoctors => tr('noMyDoctors');
  static String get myDoctor => tr('myDoctor');
  static String get medicalRecordsSubtitle => tr('medicalRecordsSubtitle');
  static String get medicineOrdersSubtitle => tr('medicineOrdersSubtitle');
  static String get settingsSubtitle => tr('settingsSubtitle');
  static String get noSearchResults => tr('noSearchResults');
  static String get recordFieldsRequired => tr('recordFieldsRequired');
  static String get clearSearch => tr('clearSearch');
  static String get startConversation => tr('startConversation');
  static String get typeYourMessage => tr('typeYourMessage');
  static String get online => tr('online');
  static String get doctorDetailsSubtitle => tr('doctorDetailsSubtitle');
  static String get clinicLocation => tr('clinicLocation');
  static String get chatWithDoctor => tr('chatWithDoctor');
  static String get yourDetails => tr('yourDetails');
  static String get dateAndTime => tr('dateAndTime');
  static String get chooseDate => tr('chooseDate');
  static String get chooseTime => tr('chooseTime');

  static String get supportedHours => tr('supportedHours');

  static String get noSupportedHoursForThisDay =>
      tr('noSupportedHoursForThisDay');

  static String get supportRequest => tr('supportRequest');

  static String get supportProofRequiredHint => tr('supportProofRequiredHint');

  static String get uploadSupportProof => tr('uploadSupportProof');

  static String get proofUploaded => tr('proofUploaded');

  static String get supportProofRequired => tr('supportProofRequired');
  static const List<String> searchSupportedKeywords = <String>[
    'free',
    'supported',
    'sponsored',
    'charity',
    'charitable',
    'مجاني',
    'مجانية',
    'مدعوم',
    'مدعومة',
  ];
  static const List<String> searchPaidKeywords = <String>[
    'paid',
    'مدفوع',
    'مدفوعة',
  ];
  static const List<String> searchGeneralKeywords = <String>[
    'general',
    'عام',
    'عامة',
    'عامه',
  ];

  /// Cross-language specialty aliases used by home search.
  /// Add new specialty synonyms here (Arabic/English) when needed.
  static const Map<String, List<String>> searchSpecialtyAliases =
      <String, List<String>>{
    'general': <String>['general', 'عام', 'عامة', 'عامه'],
    'dentist': <String>[
      'dentist',
      'dental',
      'dentistry',
      'teeth',
      'tooth',
      'اسنان',
      'أسنان',
      'سن',
      'طب اسنان',
      'طب أسنان',
    ],
    'cardiology': <String>[
      'cardio',
      'cardiology',
      'heart',
      'قلب',
      'قلبيه',
      'قلبية',
      'طب قلب',
    ],
    'ophthalmology': <String>[
      'eye',
      'eyes',
      'ophthalmology',
      'ophthalmologist',
      'عيون',
      'عين',
      'نظارات',
      'طب عيون',
    ],
    'dermatology': <String>[
      'skin',
      'dermatology',
      'dermatologist',
      'جلدية',
      'جلديه',
      'جلد',
      'بشرة',
    ],
    'pediatrics': <String>[
      'pediatric',
      'pediatrics',
      'children',
      'child',
      'kids',
      'اطفال',
      'أطفال',
      'طفل',
    ],
    'orthopedics': <String>[
      'orthopedic',
      'orthopedics',
      'ortho',
      'bone',
      'bones',
      'عظام',
      'عظم',
      'مفاصل',
    ],
    'neurology': <String>[
      'neurology',
      'neurologist',
      'neuro',
      'brain',
      'اعصاب',
      'أعصاب',
      'مخ',
      'اعصاب ومخ',
    ],
    'gynecology': <String>[
      'gynecology',
      'obgyn',
      'gyn',
      'women',
      'نساء',
      'نسائية',
      'نسائيه',
      'ولادة',
    ],
    'internal': <String>[
      'internal',
      'internal medicine',
      'باطنة',
      'باطني',
      'باطنيه',
      'باطنية',
    ],
    'ent': <String>[
      'ent',
      'ear',
      'nose',
      'throat',
      'انف واذن وحنجرة',
      'أنف وأذن وحنجرة',
      'انف',
      'أنف',
      'اذن',
      'أذن',
      'حنجرة',
    ],
    'psychiatry': <String>[
      'psychiatry',
      'psychiatrist',
      'psychology',
      'psychologist',
      'نفسية',
      'نفسي',
      'نفسيه',
    ],
  };
  static String get patientNameRequired => tr('patientNameRequired');
  static String get contactNumberRequired => tr('contactNumberRequired');
  static String get invalidContactNumber => tr('invalidContactNumber');
  static String get pleaseLoginFirst => tr('pleaseLoginFirst');
  static String get retry => tr('retry');
  static String get couldNotLoadDoctor => tr('couldNotLoadDoctor');
  static String get slotSyncError => tr('slotSyncError');
  static String get patientPhoto => tr('patientPhoto');
  static String get saveChanges => tr('saveChanges');
  static String get profilePhoto => tr('profilePhoto');
  static String get changePhoto => tr('changePhoto');
  static String get selectDateOfBirth => tr('selectDateOfBirth');
  static String get patientInfoSubtitle => tr('patientInfoSubtitle');
  static String get noRecordsYet => tr('noRecordsYet');
  static String get tapRecordHint => tr('tapRecordHint');

  static const String unauthorized =
      'You are not authorized to perform this action.';
  static const String uploadFailed = 'Image upload failed.';
  static const String payloadTooLarge = 'The file is too large to upload.';
  static const String bucketNotFound = 'Storage bucket not found.';
  static const String quotaExceeded = 'Storage quota exceeded.';
  static const String unknownError = 'An unknown error occurred.';
}
