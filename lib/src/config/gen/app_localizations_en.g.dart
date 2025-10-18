// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get initializationFailed => 'Initialization failed';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get error => 'Error';

  @override
  String errorType(String error) {
    return 'Error Type: $error';
  }

  @override
  String get registrationError =>
      'An error occurred while registering. Please try again.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get googleSignInFailed => 'Google Sign-In failed. Please try again.';

  @override
  String get retry => 'Повторить';

  @override
  String get sos => 'SOS';

  @override
  String get emergencyServicesKazakhstan => 'Emergency services of Kazakhstan';

  @override
  String get mchs => 'MES';

  @override
  String get unifiedEmergencyServiceDescription =>
      'Unified emergency response service. Fire, accidents, crimes, medical help.';

  @override
  String get police => 'Police';

  @override
  String get policeDescription => 'Crimes, theft, public order violations.';

  @override
  String get ambulance => 'Ambulance';

  @override
  String get ambulanceDescription =>
      'Medical emergencies, injuries, poisoning.';

  @override
  String get fireService => 'Fire service';

  @override
  String get fireServiceDescription => 'Fires, smoke, gas accidents.';

  @override
  String get gasEmergency => 'Gas emergency';

  @override
  String get gasEmergencyDescription =>
      'Gas leaks, gas smell, pipeline accidents.';

  @override
  String get qrCodeForCheckIn => 'QR code for check-in';

  @override
  String get showThisCodeAtReception =>
      'Show this code at the reception for\nquick check-in';

  @override
  String get saveScreenshotOrShowToAdmin =>
      'Save a screenshot or show the screen to the administrator';

  @override
  String get reservationConfirmed => 'Reservation confirmed';

  @override
  String get readyForCheckIn => 'Ready for check-in';

  @override
  String get importantInformation => 'Important information';

  @override
  String get checkInOutTimeInfo => 'Check-in from 14:00, check-out until 12:00';

  @override
  String get idRequiredInfo => 'An ID will be required at check-in';

  @override
  String get scanIssuesContactAdmin =>
      'If you have scanning issues, contact the administrator';

  @override
  String get hotelKazakhstan => 'Hotel Kazakhstan';

  @override
  String get requiredField => 'Required';

  @override
  String get luxRoomTwoAdults => 'Luxury room • 2 adults';

  @override
  String get checkIn => 'Check-in';

  @override
  String get checkOut => 'Check-out';

  @override
  String get nights => 'Nights';

  @override
  String get guests => 'Guests';

  @override
  String get contact => 'Contact';

  @override
  String get whatsappBookingMessage =>
      'Hello, I am writing about booking from the Smart Tourist app.';

  @override
  String get route => 'Route';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get logoutFromAccount => 'Log out from account';

  @override
  String get citizenship => 'Citizenship';

  @override
  String get activeUntil => 'Active until';

  @override
  String get orderHistory => 'Order history';

  @override
  String get package => 'package';

  @override
  String get sep => 'Sep';

  @override
  String get active => 'Active';

  @override
  String get travelInsurance => 'Travel insurance';

  @override
  String get includedInSubscription => 'Included in subscription';

  @override
  String get completed => 'Completed';

  @override
  String get interfaceLanguage => 'Interface language';

  @override
  String get support => 'Support';

  @override
  String get helpAndFAQ => 'Help and FAQ';

  @override
  String get notifications => 'Notifications';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get failedToEnableNotifications =>
      'Failed to enable notifications. Turn on notifications in app settings first.';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String esimPackageWithSize(String package, String size) {
    return 'E-SIM $package $size';
  }

  @override
  String orderDateWithPrice(String date, String price) {
    return '$date • $price';
  }

  @override
  String orderDateWithSubscription(String date, String subscription) {
    return '$date • $subscription';
  }

  @override
  String get onboarding1Title => 'Everything a traveler needs in one app';

  @override
  String get onboarding1Subtitle =>
      'Internet, insurance, map and support in one app';

  @override
  String get onboarding2Title => 'Welcome to Kazakhstan!';

  @override
  String get onboarding2Subtitle =>
      'Smart Tourist — your personal digital guide to Kazakhstan';

  @override
  String get onboarding3Title =>
      'Subscription - cheaper internet and insurance in minutes';

  @override
  String get onboarding3Subtitle =>
      'Subscription - cheaper internet and insurance in minutes';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get done => 'Done';

  @override
  String get start => 'Start';

  @override
  String get createAccountToAccessAllFeatures =>
      'Create an account to gain\naccess to all app features';

  @override
  String get fillContactsForSecurity =>
      'Fill in your contact details\nfor your account security';

  @override
  String get lastStepUploadProfilePhoto =>
      'Final step \nupload a profile photo';

  @override
  String get enterOtpFromSms =>
      'Please enter the one-time code sent to you via SMS to continue';

  @override
  String get enterLastName => 'Enter last name';

  @override
  String get enterFirstName => 'Enter first name';

  @override
  String get middleNameOptional => 'Middle name (optional)';

  @override
  String get enterMiddleName => 'Enter middle name';

  @override
  String get haveAccountQuestion => 'Do you have an account? ';

  @override
  String get login => 'Login';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get enterPhoneNumber => 'Enter phone number';

  @override
  String get enterEmail => 'Enter email';

  @override
  String get enterPassportNumber => 'Enter number';

  @override
  String get selectDateOfBirth => 'Select date of birth';

  @override
  String get noAccountQuestion => 'Don\'t have an account?';

  @override
  String get registration => 'Sign up';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get enterSixDigitCode => 'Enter 6-digit code';

  @override
  String get confirm => 'Confirm';

  @override
  String get search => 'Search';

  @override
  String get nearby => 'Nearby';

  @override
  String get open => 'Open';

  @override
  String get open24Hours => 'Open 24 hours';

  @override
  String get highRating => 'High rating';

  @override
  String get restaurantsDescription => 'Places where taste comes first';

  @override
  String get tourismDescription =>
      'Discover the beauty and history of our city';

  @override
  String get aul => 'Aul';

  @override
  String get aulDescription => 'Restaurant, Astana';

  @override
  String get bellaCiao => 'Bella Ciao';

  @override
  String get bellaCiaoDescription => 'Restaurant, Astana';

  @override
  String get khanShatyr => 'Khan Shatyr';

  @override
  String get khanShatyrDescription => 'Shopping and entertainment center';

  @override
  String get botanicalGarden => 'Botanical Garden';

  @override
  String get botanicalGardenDescription => 'Park, Astana';

  @override
  String get baiterekSquare => 'Baiterek Square';

  @override
  String get baiterekSquareDescription => 'Landmark, Astana';

  @override
  String get linearPark => 'Linear Park';

  @override
  String get linearParkDescription => 'Park, Astana';

  @override
  String get km => 'km';

  @override
  String get tenge => '₸';

  @override
  String moreThanCountPlaces(String count) {
    return 'More than $count places';
  }

  @override
  String get worldCuisine => 'World cuisine';

  @override
  String get view => 'View';

  @override
  String get searchHint => 'Search';

  @override
  String get loading => 'Loading...';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get refresh => 'Refresh';

  @override
  String get favoritesEmptyMessage => 'Your favorite places\nwill appear here';

  @override
  String get welcomeMessage => 'Welcome!';

  @override
  String get aiAssistantDescription =>
      'I am your personal assistant for Kazakhstan. Ask questions about attractions, restaurants, hotels, and much more!';

  @override
  String get cafes => 'Cafes';

  @override
  String get routes => 'Routes';

  @override
  String get writeYourQuestion => 'Write your question...';

  @override
  String get kevin => 'Kevin';

  @override
  String get july2025 => 'July 2025';

  @override
  String get reviewText =>
      'The most beautiful location, friendly staff. Delicious and varied breakfasts. Special thanks to manager Vali for help at all stages of the stay, from booking to departure.';

  @override
  String get august5 => 'Aug 5';

  @override
  String get august8 => 'Aug 8';

  @override
  String get nights3 => '3';

  @override
  String get guests2 => '2';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get symphonyConcert => 'Symphony concert';

  @override
  String get augustDate => 'August, 19:00';

  @override
  String get buyTickets => 'Buy tickets';

  @override
  String get home => 'Home';

  @override
  String get aiChat => 'AI Chat';

  @override
  String get qr => 'QR';

  @override
  String get favorites => 'Favorites';

  @override
  String get profile => 'Profile';

  @override
  String get filterByPrice => 'Filter by price';

  @override
  String get filterByRating => 'Filter by rating';

  @override
  String get filterByDestination => 'Filter by destination';

  @override
  String get cloudy => 'Cloudy';

  @override
  String get astana => 'Astana';

  @override
  String get geolocationServicesDisabled => 'Geolocation services are disabled';

  @override
  String get geolocationPermissionDenied => 'Geolocation permission denied';

  @override
  String get geolocationPermissionPermanentlyDenied =>
      'Geolocation permanently denied';

  @override
  String get locationServiceDisabledMessage =>
      'Please enable location services to see your current location on the map.';

  @override
  String get locationPermissionRequired => 'Location Permission Required';

  @override
  String get locationPermissionRequiredMessage =>
      'This app needs location permission to show your current location on the map.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get venue => 'Venue';

  @override
  String get map => 'Map';

  @override
  String get guestsChoice => 'Guests’ choice';

  @override
  String get designHotelDescription =>
      'This design hotel is located 5 km from the Atakent Exhibition Centre in Almaty. It offers stylish rooms with a great view, free Wi-Fi and a 24-hour European and Turkish restaurant. The hotel offers views of Almaty and the Alatau mountains. Rooms and suites of the 4-star Kazakhstan Hotel are equipped with satellite TV and air conditioning. Soundproof windows are installed everywhere.';

  @override
  String get location => 'Location';

  @override
  String get astanaKazakhstan => 'Astana, Kazakhstan';

  @override
  String get top10Hotels => 'Top 10 hotels';

  @override
  String get ownKitchen => 'Own kitchen';

  @override
  String get moreDetails => 'More details';

  @override
  String reviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count \nreviews',
      one: '$count \nreview',
    );
    return '$_temp0';
  }

  @override
  String get contactInformation => 'Contact information';

  @override
  String get mail => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get birthDate => 'Birth date';

  @override
  String get passportData => 'Passport data';

  @override
  String get confidential => 'Confidential';

  @override
  String get passportNumberCard => 'Passport number';

  @override
  String get passportInfoProtection =>
      'This information is visible only to you and protected by encryption';

  @override
  String get kazakhstan => 'Kazakhstan';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get notFound => 'Nothing was found';

  @override
  String get noPassportNumber => 'No passport number';

  @override
  String get checkingData => 'Checking data...';

  @override
  String get creatingAccount => 'Creating account...';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get guest => 'Guest';

  @override
  String get loginToAccount => 'Login to account';

  @override
  String get registerForFavoritesAccess => 'Register to access favorites';

  @override
  String get youAreLoggedInAsGuest => 'You are logged in as guest';

  @override
  String get registerForFullProfileAccess =>
      'Register for full access to profile';

  @override
  String get selectUserType => 'Select user type';

  @override
  String get selectUserTypeSubtitle =>
      'Choose the option that best describes you';

  @override
  String get iAmTourist => 'I am a tourist (foreigner)';

  @override
  String get iAmResident => 'I am a citizen of Kazakhstan';

  @override
  String get selectLanguage => 'Select a Language';

  @override
  String get selectLanguageSubtitle =>
      'Select your preferred language for the best experience';

  @override
  String get password => 'Password';

  @override
  String get enterPassword => 'Enter password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Confirm password';

  @override
  String get noAccountYet => 'No account yet? ';

  @override
  String get noPendingRegistrationError =>
      'Error: No pending registration found. Please try registering again.';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Password must be at least 8 characters';

  @override
  String get passwordMustContainDigit =>
      'Password must contain at least one digit';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get createSecurePassword => 'Create a secure password';

  @override
  String get verifyEmailAddress => 'Verify your email address';

  @override
  String get verificationCodeSent =>
      'We sent a verification code to your email';

  @override
  String get verificationCode => 'Verification Code';

  @override
  String get resendCode => 'Resend Code';

  @override
  String get finish => 'Finish';

  @override
  String get or => 'OR';

  @override
  String get profileEditing => 'Profile Editing';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get clickIconToChangePhoto => 'Click the icon to change photo';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get passportNumber => 'Passport Number';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get email => 'Email';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get bankCardNumber => 'Bank card number';

  @override
  String get enterCardNumber => 'Enter card number';

  @override
  String get cardholderName => 'Cardholder name';

  @override
  String get enterCardholderName => 'Enter cardholder name';

  @override
  String get expirationDate => 'Expiration date';

  @override
  String get mmYY => 'MM/YY';

  @override
  String get cvv => 'CVV';

  @override
  String get addCard => 'Add Card';

  @override
  String get cardAddedSuccessfully => 'Card added successfully';

  @override
  String get failedToAddCard => 'Failed to add card';

  @override
  String get pleaseFillInAllFields => 'Please fill in all fields';

  @override
  String get profileUpdatedSuccessfully => 'Profile updated successfully';

  @override
  String get failedToUpdateProfile => 'Failed to update profile';

  @override
  String get invalidDateFormat => 'Invalid date format';

  @override
  String get pleaseFillInTheField => 'Please fill in the field';

  @override
  String get passportMustContain9Digits => 'Passport must contain 9 digits';

  @override
  String get pleaseChangeSomething => 'Please change something before saving';

  @override
  String get yourLocation => 'Your location';

  @override
  String get currentLocation => 'Current location:';

  @override
  String get update => 'Update';

  @override
  String get locationNotAvailable => 'Location not available';

  @override
  String get gettingLocation => 'Getting location...';

  @override
  String get locationPermissionDenied =>
      'Location permission is required for better recommendations.';

  @override
  String get locationServiceDisabled =>
      'Location services are disabled. Please enable them in settings.';

  @override
  String addressFormat(String city, String street, String number) {
    return '$city, $street, $number';
  }

  @override
  String get cityPrefix => 'City';

  @override
  String get streetPrefix => 'St.';

  @override
  String get enableLocationService => 'Enable Location Service';

  @override
  String get buyEsim => 'Buy eSIM';

  @override
  String get betterWithSmartTouristPlus => 'Better with';

  @override
  String get travel => 'Travel';

  @override
  String get insurance => 'Insurance';

  @override
  String get in2Minutes => 'in 2 minutes';

  @override
  String get smartTouristPlusMoreThanGuide =>
      'SmartTourist+ - more than a guide';

  @override
  String get insuranceIn2Minutes => 'Insurance in 2 minutes';

  @override
  String get profitableEsimPackages => 'Profitable eSIM packages';

  @override
  String get tryFree => 'Try for free';

  @override
  String get twoHoursFreeThen2PerDay => '2 hours free, then \\\$2 per day';

  @override
  String get askMeWhereToDineToday =>
      'Ask me, where is the best place to dine today?';

  @override
  String get categories => 'Categories';

  @override
  String get hotels => 'Hotels';

  @override
  String get restaurants => 'Restaurants';

  @override
  String get tourism => 'Tourism';

  @override
  String get entertainment => 'Entertainment';

  @override
  String placesCount(String count) {
    return '$count places';
  }

  @override
  String get rating => 'Rating';

  @override
  String get anyRating => 'Any rating';

  @override
  String get priceRange => 'Price range';

  @override
  String get from => 'FROM';

  @override
  String get to => 'TO';

  @override
  String get distanceFromMe => 'Distance from me';

  @override
  String get anyDistance => 'Any distance';

  @override
  String get filters => 'Filters';

  @override
  String get applyFilters => 'Apply filters';

  @override
  String get categoriesNotFound => 'Categories not found';

  @override
  String get clickToLoadCategories => 'Click to load categories';

  @override
  String get searchDirections => 'Search directions';

  @override
  String get placesNotFound => 'Places not found';

  @override
  String get noName => 'No name';

  @override
  String get place => 'Place';

  @override
  String get helpAndFAQDescription =>
      'Find answers to your questions or contact our team';

  @override
  String get quickLinks => 'Quick links';

  @override
  String get writeInChat => 'Write in chat';

  @override
  String get contactSupportTeam => 'Contact our support team';

  @override
  String get reportError => 'Report an error';

  @override
  String get helpUsImproveApp => 'Help us improve the app';

  @override
  String get feedback => 'Feedback';

  @override
  String get shareYourOpinion => 'Share your opinion';

  @override
  String get popularQuestions => 'Popular questions';

  @override
  String get howToCreateAccount => 'How to create an account?';

  @override
  String get howToCreateAccountAnswer =>
      'Click the \"Registration\" button, enter your email and password. After confirming your email, your account is ready for use.';

  @override
  String get howToChangePassword => 'How to change password?';

  @override
  String get howToChangePasswordAnswer =>
      'Go to Profile > Settings > Change Password. Enter your current password and new password twice to confirm.';

  @override
  String get howToAddPaymentMethod => 'How to add a payment method?';

  @override
  String get howToAddPaymentMethodAnswer =>
      'Go to Profile > Payment Method > Add Card. Enter your card details and save for future purchases.';

  @override
  String get canCancelBooking => 'Is it possible to cancel a booking?';

  @override
  String get canCancelBookingAnswer =>
      'Yes, you can cancel bookings up to 24 hours before check-in. Go to your order history and select \"Cancel\".';

  @override
  String get howToGetRefund => 'How to get a refund?';

  @override
  String get howToGetRefundAnswer =>
      'Refunds are processed automatically within 5-7 business days to your original payment method after cancellation.';

  @override
  String get couldNotOpenWhatsApp => 'Could not open WhatsApp';

  @override
  String get failedToOpenWhatsApp => 'Failed to open WhatsApp';

  @override
  String get couldNotOpenEmailClient => 'Could not open email client';

  @override
  String get failedToOpenEmailClient => 'Failed to open email client';

  @override
  String get platformNotSupported => 'Platform not supported';

  @override
  String get couldNotOpenStore => 'Could not open store';

  @override
  String get failedToOpenAppStore => 'Failed to open app store';

  @override
  String get requiredFieldError => 'Please fill in this field';

  @override
  String get invalidFormatError => 'Invalid format';

  @override
  String get minLengthError => 'Minimum 2 characters';

  @override
  String get onlyLettersError => 'Only letters are allowed';

  @override
  String get reset => 'Reset';

  @override
  String get locationPermissionDeniedForever =>
      'Please enable location in app settings.';

  @override
  String get locationTimeout =>
      'Location request timed out. Please check your GPS settings and try again.';

  @override
  String get locationError => 'Failed to get your location. Please try again.';

  @override
  String get locationUnknownError =>
      'An unknown error occurred while getting your location.';

  @override
  String get enableLocationPermission => 'Enable Location Permission';
}
