import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.g.dart';
import 'app_localizations_ru.g.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.g.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Выберите язык'**
  String get chooseLanguage;

  /// No description provided for @initializationFailed.
  ///
  /// In ru, this message translates to:
  /// **'Инициализация завершилась с ошибкой'**
  String get initializationFailed;

  /// No description provided for @backToHome.
  ///
  /// In ru, this message translates to:
  /// **'Вернуться на главную страницу'**
  String get backToHome;

  /// No description provided for @yes.
  ///
  /// In ru, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ru, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @error.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get error;

  /// No description provided for @errorType.
  ///
  /// In ru, this message translates to:
  /// **'Тип ошибки: {error}'**
  String errorType(String error);

  /// No description provided for @registrationError.
  ///
  /// In ru, this message translates to:
  /// **'Произошла ошибка при регистрации. Пожалуйста, попробуйте ещё раз.'**
  String get registrationError;

  /// No description provided for @continueWithGoogle.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить с Google'**
  String get continueWithGoogle;

  /// No description provided for @googleSignInFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось войти в Google. Попробуйте ещё раз.'**
  String get googleSignInFailed;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @sos.
  ///
  /// In ru, this message translates to:
  /// **'SOS'**
  String get sos;

  /// No description provided for @emergencyServicesKazakhstan.
  ///
  /// In ru, this message translates to:
  /// **'Экстренные службы Казахстана'**
  String get emergencyServicesKazakhstan;

  /// No description provided for @mchs.
  ///
  /// In ru, this message translates to:
  /// **'МЧС'**
  String get mchs;

  /// No description provided for @unifiedEmergencyServiceDescription.
  ///
  /// In ru, this message translates to:
  /// **'Единая служба экстренного реагирования. Пожар, ДТП, преступления, медицинская помощь.'**
  String get unifiedEmergencyServiceDescription;

  /// No description provided for @police.
  ///
  /// In ru, this message translates to:
  /// **'Полиция'**
  String get police;

  /// No description provided for @policeDescription.
  ///
  /// In ru, this message translates to:
  /// **'Преступления, кражи, нарушение общественного порядка.'**
  String get policeDescription;

  /// No description provided for @ambulance.
  ///
  /// In ru, this message translates to:
  /// **'Скорая помощь'**
  String get ambulance;

  /// No description provided for @ambulanceDescription.
  ///
  /// In ru, this message translates to:
  /// **'Медицинская экстренная помощь, травмы, отравления.'**
  String get ambulanceDescription;

  /// No description provided for @fireService.
  ///
  /// In ru, this message translates to:
  /// **'Пожарная служба'**
  String get fireService;

  /// No description provided for @fireServiceDescription.
  ///
  /// In ru, this message translates to:
  /// **'Пожары, задымления, аварии с газом.'**
  String get fireServiceDescription;

  /// No description provided for @gasEmergency.
  ///
  /// In ru, this message translates to:
  /// **'Аварийная газовая'**
  String get gasEmergency;

  /// No description provided for @gasEmergencyDescription.
  ///
  /// In ru, this message translates to:
  /// **'Утечки газа, запах газа, аварии газопроводов.'**
  String get gasEmergencyDescription;

  /// No description provided for @qrCodeForCheckIn.
  ///
  /// In ru, this message translates to:
  /// **'QR-код для заселения'**
  String get qrCodeForCheckIn;

  /// No description provided for @showThisCodeAtReception.
  ///
  /// In ru, this message translates to:
  /// **'Покажите этот код на ресепшене для\nбыстрого заселения'**
  String get showThisCodeAtReception;

  /// No description provided for @saveScreenshotOrShowToAdmin.
  ///
  /// In ru, this message translates to:
  /// **'Сохраните скриншот или покажите экран администратору'**
  String get saveScreenshotOrShowToAdmin;

  /// No description provided for @reservationConfirmed.
  ///
  /// In ru, this message translates to:
  /// **'Бронирование подтверждено'**
  String get reservationConfirmed;

  /// No description provided for @readyForCheckIn.
  ///
  /// In ru, this message translates to:
  /// **'Готово к заселению'**
  String get readyForCheckIn;

  /// No description provided for @importantInformation.
  ///
  /// In ru, this message translates to:
  /// **'Важная информация'**
  String get importantInformation;

  /// No description provided for @checkInOutTimeInfo.
  ///
  /// In ru, this message translates to:
  /// **'Заселение с 14:00, выселение до 12:00'**
  String get checkInOutTimeInfo;

  /// No description provided for @idRequiredInfo.
  ///
  /// In ru, this message translates to:
  /// **'При заселении потребуется документ, удостоверяющий личность'**
  String get idRequiredInfo;

  /// No description provided for @scanIssuesContactAdmin.
  ///
  /// In ru, this message translates to:
  /// **'При проблемах со сканированием обратитесь к администратору'**
  String get scanIssuesContactAdmin;

  /// No description provided for @hotelKazakhstan.
  ///
  /// In ru, this message translates to:
  /// **'Отель Kazakhstan'**
  String get hotelKazakhstan;

  /// No description provided for @requiredField.
  ///
  /// In ru, this message translates to:
  /// **'Обязательное поле'**
  String get requiredField;

  /// No description provided for @luxRoomTwoAdults.
  ///
  /// In ru, this message translates to:
  /// **'Люкс номер • 2 взрослых'**
  String get luxRoomTwoAdults;

  /// No description provided for @checkIn.
  ///
  /// In ru, this message translates to:
  /// **'Заезд'**
  String get checkIn;

  /// No description provided for @checkOut.
  ///
  /// In ru, this message translates to:
  /// **'Выезд'**
  String get checkOut;

  /// No description provided for @nights.
  ///
  /// In ru, this message translates to:
  /// **'Ночей'**
  String get nights;

  /// No description provided for @guests.
  ///
  /// In ru, this message translates to:
  /// **'Гостей'**
  String get guests;

  /// No description provided for @contact.
  ///
  /// In ru, this message translates to:
  /// **'Связаться'**
  String get contact;

  /// No description provided for @whatsappBookingMessage.
  ///
  /// In ru, this message translates to:
  /// **'Здравствуйте, пишу по поводу бронирования из приложения Smart Tourist.'**
  String get whatsappBookingMessage;

  /// No description provided for @route.
  ///
  /// In ru, this message translates to:
  /// **'Маршрут'**
  String get route;

  /// No description provided for @settings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logout;

  /// No description provided for @logoutFromAccount.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта'**
  String get logoutFromAccount;

  /// No description provided for @citizenship.
  ///
  /// In ru, this message translates to:
  /// **'Гражданство'**
  String get citizenship;

  /// No description provided for @activeUntil.
  ///
  /// In ru, this message translates to:
  /// **'Активна до'**
  String get activeUntil;

  /// No description provided for @orderHistory.
  ///
  /// In ru, this message translates to:
  /// **'История заказов'**
  String get orderHistory;

  /// No description provided for @package.
  ///
  /// In ru, this message translates to:
  /// **'пакет'**
  String get package;

  /// No description provided for @sep.
  ///
  /// In ru, this message translates to:
  /// **'сен'**
  String get sep;

  /// No description provided for @active.
  ///
  /// In ru, this message translates to:
  /// **'Активен'**
  String get active;

  /// No description provided for @travelInsurance.
  ///
  /// In ru, this message translates to:
  /// **'Туристическая страховка'**
  String get travelInsurance;

  /// No description provided for @includedInSubscription.
  ///
  /// In ru, this message translates to:
  /// **'Включена в подписку'**
  String get includedInSubscription;

  /// No description provided for @completed.
  ///
  /// In ru, this message translates to:
  /// **'Завершен'**
  String get completed;

  /// No description provided for @interfaceLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык интерфейса'**
  String get interfaceLanguage;

  /// No description provided for @support.
  ///
  /// In ru, this message translates to:
  /// **'Поддержка'**
  String get support;

  /// No description provided for @helpAndFAQ.
  ///
  /// In ru, this message translates to:
  /// **'Помощь и FAQ'**
  String get helpAndFAQ;

  /// No description provided for @notifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notifications;

  /// No description provided for @enabled.
  ///
  /// In ru, this message translates to:
  /// **'Включены'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In ru, this message translates to:
  /// **'Отключены'**
  String get disabled;

  /// No description provided for @failedToEnableNotifications.
  ///
  /// In ru, this message translates to:
  /// **'Сначала включите уведомления в настройках приложения.'**
  String get failedToEnableNotifications;

  /// No description provided for @errorOccurred.
  ///
  /// In ru, this message translates to:
  /// **'Произошла ошибка'**
  String get errorOccurred;

  /// No description provided for @esimPackageWithSize.
  ///
  /// In ru, this message translates to:
  /// **'E-SIM {package} {size}'**
  String esimPackageWithSize(String package, String size);

  /// No description provided for @orderDateWithPrice.
  ///
  /// In ru, this message translates to:
  /// **'{date} • {price}'**
  String orderDateWithPrice(String date, String price);

  /// No description provided for @orderDateWithSubscription.
  ///
  /// In ru, this message translates to:
  /// **'{date} • {subscription}'**
  String orderDateWithSubscription(String date, String subscription);

  /// No description provided for @onboarding1Title.
  ///
  /// In ru, this message translates to:
  /// **'Полезные сервисы под рукой'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Subtitle.
  ///
  /// In ru, this message translates to:
  /// **'Интернет, страховка, карта и помощь в одном приложении'**
  String get onboarding1Subtitle;

  /// No description provided for @onboarding2Title.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать в Казахстан!'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Subtitle.
  ///
  /// In ru, this message translates to:
  /// **'Smart Tourist — ваш персональный цифровой гид по Казахстану'**
  String get onboarding2Subtitle;

  /// No description provided for @onboarding3Title.
  ///
  /// In ru, this message translates to:
  /// **'Экономьте и путешествуйте спокойно.'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Subtitle.
  ///
  /// In ru, this message translates to:
  /// **'Подписка - интернет дешевле и страховка за минуты'**
  String get onboarding3Subtitle;

  /// No description provided for @back.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get back;

  /// No description provided for @next.
  ///
  /// In ru, this message translates to:
  /// **'Далее'**
  String get next;

  /// No description provided for @done.
  ///
  /// In ru, this message translates to:
  /// **'Завершить'**
  String get done;

  /// No description provided for @start.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get start;

  /// No description provided for @createAccountToAccessAllFeatures.
  ///
  /// In ru, this message translates to:
  /// **'Создайте аккаунт, чтобы получить\nдоступ ко всем функциям приложения'**
  String get createAccountToAccessAllFeatures;

  /// No description provided for @fillContactsForSecurity.
  ///
  /// In ru, this message translates to:
  /// **'Заполните контактные данные\nдля безопасности вашего аккаунта'**
  String get fillContactsForSecurity;

  /// No description provided for @lastStepUploadProfilePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Последний штрих —\nзагрузите фото профиля'**
  String get lastStepUploadProfilePhoto;

  /// No description provided for @enterOtpFromSms.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, введите одноразовый код, отправленный вам в SMS, чтобы продолжить'**
  String get enterOtpFromSms;

  /// No description provided for @enterLastName.
  ///
  /// In ru, this message translates to:
  /// **'Введите фамилию'**
  String get enterLastName;

  /// No description provided for @enterFirstName.
  ///
  /// In ru, this message translates to:
  /// **'Введите имя'**
  String get enterFirstName;

  /// No description provided for @middleNameOptional.
  ///
  /// In ru, this message translates to:
  /// **'Отчество (при наличии)'**
  String get middleNameOptional;

  /// No description provided for @enterMiddleName.
  ///
  /// In ru, this message translates to:
  /// **'Введите отчество'**
  String get enterMiddleName;

  /// No description provided for @haveAccountQuestion.
  ///
  /// In ru, this message translates to:
  /// **'У вас есть аккаунт? '**
  String get haveAccountQuestion;

  /// No description provided for @login.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get login;

  /// No description provided for @phoneNumber.
  ///
  /// In ru, this message translates to:
  /// **'Номер телефона'**
  String get phoneNumber;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In ru, this message translates to:
  /// **'Введите номер телефона'**
  String get enterPhoneNumber;

  /// No description provided for @enterEmail.
  ///
  /// In ru, this message translates to:
  /// **'Введите email'**
  String get enterEmail;

  /// No description provided for @enterPassportNumber.
  ///
  /// In ru, this message translates to:
  /// **'Введите номер'**
  String get enterPassportNumber;

  /// No description provided for @selectDateOfBirth.
  ///
  /// In ru, this message translates to:
  /// **'Выберите дату рождения'**
  String get selectDateOfBirth;

  /// No description provided for @noAccountQuestion.
  ///
  /// In ru, this message translates to:
  /// **'У вас нет аккаунта?'**
  String get noAccountQuestion;

  /// No description provided for @registration.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация'**
  String get registration;

  /// No description provided for @addPhoto.
  ///
  /// In ru, this message translates to:
  /// **'Добавить фото'**
  String get addPhoto;

  /// No description provided for @enterSixDigitCode.
  ///
  /// In ru, this message translates to:
  /// **'Введите 6-значный код'**
  String get enterSixDigitCode;

  /// No description provided for @confirm.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердить'**
  String get confirm;

  /// No description provided for @search.
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get search;

  /// No description provided for @nearby.
  ///
  /// In ru, this message translates to:
  /// **'Рядом'**
  String get nearby;

  /// No description provided for @open.
  ///
  /// In ru, this message translates to:
  /// **'Открыто'**
  String get open;

  /// No description provided for @open24Hours.
  ///
  /// In ru, this message translates to:
  /// **'Круглосуточно'**
  String get open24Hours;

  /// No description provided for @highRating.
  ///
  /// In ru, this message translates to:
  /// **'Высокий рейтинг'**
  String get highRating;

  /// No description provided for @restaurantsDescription.
  ///
  /// In ru, this message translates to:
  /// **'Места, где вкус — на первом месте'**
  String get restaurantsDescription;

  /// No description provided for @tourismDescription.
  ///
  /// In ru, this message translates to:
  /// **'Откройте красоты и историю нашего города'**
  String get tourismDescription;

  /// No description provided for @aul.
  ///
  /// In ru, this message translates to:
  /// **'Aul'**
  String get aul;

  /// No description provided for @aulDescription.
  ///
  /// In ru, this message translates to:
  /// **'Ресторан, Астана'**
  String get aulDescription;

  /// No description provided for @bellaCiao.
  ///
  /// In ru, this message translates to:
  /// **'Bella Ciao'**
  String get bellaCiao;

  /// No description provided for @bellaCiaoDescription.
  ///
  /// In ru, this message translates to:
  /// **'Ресторан, Астана'**
  String get bellaCiaoDescription;

  /// No description provided for @khanShatyr.
  ///
  /// In ru, this message translates to:
  /// **'Хан Шатыр'**
  String get khanShatyr;

  /// No description provided for @khanShatyrDescription.
  ///
  /// In ru, this message translates to:
  /// **'Торгово-развлекательный центр'**
  String get khanShatyrDescription;

  /// No description provided for @botanicalGarden.
  ///
  /// In ru, this message translates to:
  /// **'Ботанический сад'**
  String get botanicalGarden;

  /// No description provided for @botanicalGardenDescription.
  ///
  /// In ru, this message translates to:
  /// **'Парк, Астана'**
  String get botanicalGardenDescription;

  /// No description provided for @baiterekSquare.
  ///
  /// In ru, this message translates to:
  /// **'Площадь Бәйтерек'**
  String get baiterekSquare;

  /// No description provided for @baiterekSquareDescription.
  ///
  /// In ru, this message translates to:
  /// **'Достопримечательность, Астана'**
  String get baiterekSquareDescription;

  /// No description provided for @linearPark.
  ///
  /// In ru, this message translates to:
  /// **'Линейный парк'**
  String get linearPark;

  /// No description provided for @linearParkDescription.
  ///
  /// In ru, this message translates to:
  /// **'Парк, Астана'**
  String get linearParkDescription;

  /// No description provided for @km.
  ///
  /// In ru, this message translates to:
  /// **'км'**
  String get km;

  /// No description provided for @tenge.
  ///
  /// In ru, this message translates to:
  /// **'₸'**
  String get tenge;

  /// No description provided for @moreThanCountPlaces.
  ///
  /// In ru, this message translates to:
  /// **'Более {count} мест'**
  String moreThanCountPlaces(String count);

  /// No description provided for @worldCuisine.
  ///
  /// In ru, this message translates to:
  /// **'Кухня мира'**
  String get worldCuisine;

  /// No description provided for @view.
  ///
  /// In ru, this message translates to:
  /// **'Смотреть'**
  String get view;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get searchHint;

  /// No description provided for @loading.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка...'**
  String get loading;

  /// No description provided for @coordinates.
  ///
  /// In ru, this message translates to:
  /// **'Координаты'**
  String get coordinates;

  /// No description provided for @refresh.
  ///
  /// In ru, this message translates to:
  /// **'Обновить'**
  String get refresh;

  /// No description provided for @favoritesEmptyMessage.
  ///
  /// In ru, this message translates to:
  /// **'Здесь будут избранные\nвами заведения'**
  String get favoritesEmptyMessage;

  /// No description provided for @welcomeMessage.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать!'**
  String get welcomeMessage;

  /// No description provided for @aiAssistantDescription.
  ///
  /// In ru, this message translates to:
  /// **'Я ваш персональный помощник по Казахстану. Задавайте вопросы о достопримечательностях, ресторанах, отелях и многом другом!'**
  String get aiAssistantDescription;

  /// No description provided for @cafes.
  ///
  /// In ru, this message translates to:
  /// **'Кафе'**
  String get cafes;

  /// No description provided for @routes.
  ///
  /// In ru, this message translates to:
  /// **'Маршруты'**
  String get routes;

  /// No description provided for @writeYourQuestion.
  ///
  /// In ru, this message translates to:
  /// **'Напишите ваш вопрос...'**
  String get writeYourQuestion;

  /// No description provided for @kevin.
  ///
  /// In ru, this message translates to:
  /// **'Кевин'**
  String get kevin;

  /// No description provided for @july2025.
  ///
  /// In ru, this message translates to:
  /// **'июль 2025 г.'**
  String get july2025;

  /// No description provided for @reviewText.
  ///
  /// In ru, this message translates to:
  /// **'Самое прекрасное местоположение, дружелюбный персонал. Вкуснейшие и разнообразные завтраки. Отдельная благодарность менеджеру Вали за помощь на всех этапах проживания, от бронирования до отъезда'**
  String get reviewText;

  /// No description provided for @august5.
  ///
  /// In ru, this message translates to:
  /// **'5 авг'**
  String get august5;

  /// No description provided for @august8.
  ///
  /// In ru, this message translates to:
  /// **'8 авг'**
  String get august8;

  /// No description provided for @nights3.
  ///
  /// In ru, this message translates to:
  /// **'3'**
  String get nights3;

  /// No description provided for @guests2.
  ///
  /// In ru, this message translates to:
  /// **'2'**
  String get guests2;

  /// No description provided for @comingSoon.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get comingSoon;

  /// No description provided for @symphonyConcert.
  ///
  /// In ru, this message translates to:
  /// **'Симфонический концерт'**
  String get symphonyConcert;

  /// No description provided for @augustDate.
  ///
  /// In ru, this message translates to:
  /// **'августа, 19:00'**
  String get augustDate;

  /// No description provided for @buyTickets.
  ///
  /// In ru, this message translates to:
  /// **'Купить билеты'**
  String get buyTickets;

  /// No description provided for @home.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get home;

  /// No description provided for @aiChat.
  ///
  /// In ru, this message translates to:
  /// **'AI-чат'**
  String get aiChat;

  /// No description provided for @qr.
  ///
  /// In ru, this message translates to:
  /// **'QR'**
  String get qr;

  /// No description provided for @favorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get favorites;

  /// No description provided for @profile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get profile;

  /// No description provided for @filterByPrice.
  ///
  /// In ru, this message translates to:
  /// **'Фильтр по цене'**
  String get filterByPrice;

  /// No description provided for @filterByRating.
  ///
  /// In ru, this message translates to:
  /// **'Фильтр по рейтингу'**
  String get filterByRating;

  /// No description provided for @filterByDestination.
  ///
  /// In ru, this message translates to:
  /// **'Фильтр по направлению'**
  String get filterByDestination;

  /// No description provided for @cloudy.
  ///
  /// In ru, this message translates to:
  /// **'Облачно'**
  String get cloudy;

  /// No description provided for @astana.
  ///
  /// In ru, this message translates to:
  /// **'Астана'**
  String get astana;

  /// No description provided for @geolocationServicesDisabled.
  ///
  /// In ru, this message translates to:
  /// **'Службы геолокации отключены'**
  String get geolocationServicesDisabled;

  /// No description provided for @geolocationPermissionDenied.
  ///
  /// In ru, this message translates to:
  /// **'Разрешение на доступ к геолокации отклонено'**
  String get geolocationPermissionDenied;

  /// No description provided for @geolocationPermissionPermanentlyDenied.
  ///
  /// In ru, this message translates to:
  /// **'Доступ к геолокации навсегда запрещён'**
  String get geolocationPermissionPermanentlyDenied;

  /// No description provided for @locationServiceDisabledMessage.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, включите службы геолокации, чтобы видеть ваше текущее местоположение на карте.'**
  String get locationServiceDisabledMessage;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In ru, this message translates to:
  /// **'Требуется разрешение на геолокацию'**
  String get locationPermissionRequired;

  /// No description provided for @locationPermissionRequiredMessage.
  ///
  /// In ru, this message translates to:
  /// **'Это приложение нуждается в разрешении на геолокацию для отображения вашего текущего местоположения на карте.'**
  String get locationPermissionRequiredMessage;

  /// No description provided for @openSettings.
  ///
  /// In ru, this message translates to:
  /// **'Открыть настройки'**
  String get openSettings;

  /// No description provided for @venue.
  ///
  /// In ru, this message translates to:
  /// **'Заведение'**
  String get venue;

  /// No description provided for @map.
  ///
  /// In ru, this message translates to:
  /// **'Карта'**
  String get map;

  /// No description provided for @guestsChoice.
  ///
  /// In ru, this message translates to:
  /// **'Выбор гостей'**
  String get guestsChoice;

  /// No description provided for @designHotelDescription.
  ///
  /// In ru, this message translates to:
  /// **'Этот дизайн-отель расположен в 5 км от выставочного центра «Атакент» в городе Алматы. К услугам гостей стильные номера с великолепным видом, бесплатный Wi-Fi и круглосуточный ресторан европейской и турецкой кухни. С высоты отеля открываются виды на Алматы и горы Алатау. Номера и люксы 4-звездочного отеля «Казахстан» оборудованы телевизором со спутниковыми каналами и кондиционером. Везде установлены звукоизолированные окна.'**
  String get designHotelDescription;

  /// No description provided for @location.
  ///
  /// In ru, this message translates to:
  /// **'Расположение'**
  String get location;

  /// No description provided for @astanaKazakhstan.
  ///
  /// In ru, this message translates to:
  /// **'Астана, Казахстан'**
  String get astanaKazakhstan;

  /// No description provided for @top10Hotels.
  ///
  /// In ru, this message translates to:
  /// **'Входит в топ-10 отелей'**
  String get top10Hotels;

  /// No description provided for @ownKitchen.
  ///
  /// In ru, this message translates to:
  /// **'Своя кухня'**
  String get ownKitchen;

  /// No description provided for @moreDetails.
  ///
  /// In ru, this message translates to:
  /// **'Подробнее'**
  String get moreDetails;

  /// No description provided for @reviews.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =1{{count} \nотзыв} other{{count} \nотзывов}}'**
  String reviews(int count);

  /// No description provided for @contactInformation.
  ///
  /// In ru, this message translates to:
  /// **'Контактная информация'**
  String get contactInformation;

  /// No description provided for @mail.
  ///
  /// In ru, this message translates to:
  /// **'Почта'**
  String get mail;

  /// No description provided for @phone.
  ///
  /// In ru, this message translates to:
  /// **'Телефон'**
  String get phone;

  /// No description provided for @birthDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата рождения'**
  String get birthDate;

  /// No description provided for @passportData.
  ///
  /// In ru, this message translates to:
  /// **'Паспортные данные'**
  String get passportData;

  /// No description provided for @confidential.
  ///
  /// In ru, this message translates to:
  /// **'Конфиденциально'**
  String get confidential;

  /// No description provided for @passportNumberCard.
  ///
  /// In ru, this message translates to:
  /// **'Номер паспорта'**
  String get passportNumberCard;

  /// No description provided for @passportInfoProtection.
  ///
  /// In ru, this message translates to:
  /// **'Данная информация видна только вам и защищена шифрованием'**
  String get passportInfoProtection;

  /// No description provided for @kazakhstan.
  ///
  /// In ru, this message translates to:
  /// **'Казахстан'**
  String get kazakhstan;

  /// No description provided for @somethingWentWrong.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так'**
  String get somethingWentWrong;

  /// No description provided for @notFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get notFound;

  /// No description provided for @noPassportNumber.
  ///
  /// In ru, this message translates to:
  /// **'Нет номера паспорта'**
  String get noPassportNumber;

  /// No description provided for @checkingData.
  ///
  /// In ru, this message translates to:
  /// **'Проверяем данные...'**
  String get checkingData;

  /// No description provided for @creatingAccount.
  ///
  /// In ru, this message translates to:
  /// **'Создаем аккаунт...'**
  String get creatingAccount;

  /// No description provided for @continueAsGuest.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить как гость'**
  String get continueAsGuest;

  /// No description provided for @guest.
  ///
  /// In ru, this message translates to:
  /// **'Гость'**
  String get guest;

  /// No description provided for @loginToAccount.
  ///
  /// In ru, this message translates to:
  /// **'Войти в аккаунт'**
  String get loginToAccount;

  /// No description provided for @registerForFavoritesAccess.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрируйтесь для доступа к избранному'**
  String get registerForFavoritesAccess;

  /// No description provided for @youAreLoggedInAsGuest.
  ///
  /// In ru, this message translates to:
  /// **'Вы вошли как гость'**
  String get youAreLoggedInAsGuest;

  /// No description provided for @registerForFullProfileAccess.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрируйтесь для полного доступа к профилю'**
  String get registerForFullProfileAccess;

  /// No description provided for @selectUserType.
  ///
  /// In ru, this message translates to:
  /// **'Выберите тип пользователя'**
  String get selectUserType;

  /// No description provided for @selectUserTypeSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите вариант, который лучше всего вас описывает'**
  String get selectUserTypeSubtitle;

  /// No description provided for @iAmTourist.
  ///
  /// In ru, this message translates to:
  /// **'Я турист (иностранец)'**
  String get iAmTourist;

  /// No description provided for @iAmResident.
  ///
  /// In ru, this message translates to:
  /// **'Я гражданин Казахстана'**
  String get iAmResident;

  /// No description provided for @selectLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Выберите язык'**
  String get selectLanguage;

  /// No description provided for @selectLanguageSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите предпочитаемый язык для наилучшего восприятия'**
  String get selectLanguageSubtitle;

  /// No description provided for @password.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get password;

  /// No description provided for @enterPassword.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль'**
  String get enterPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите пароль'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите пароль'**
  String get confirmPasswordHint;

  /// No description provided for @noAccountYet.
  ///
  /// In ru, this message translates to:
  /// **'Нет учётной записи? '**
  String get noAccountYet;

  /// No description provided for @noPendingRegistrationError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка: Ожидающая регистрация не найдена. Пожалуйста, попробуйте зарегистрироваться снова.'**
  String get noPendingRegistrationError;

  /// No description provided for @passwordRequired.
  ///
  /// In ru, this message translates to:
  /// **'Пароль обязателен'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In ru, this message translates to:
  /// **'Пароль должен содержать минимум 8 символов'**
  String get passwordMinLength;

  /// No description provided for @passwordMustContainDigit.
  ///
  /// In ru, this message translates to:
  /// **'Пароль должен содержать хотя бы одну цифру'**
  String get passwordMustContainDigit;

  /// No description provided for @pleaseConfirmPassword.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, подтвердите пароль'**
  String get pleaseConfirmPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordsDoNotMatch;

  /// No description provided for @createSecurePassword.
  ///
  /// In ru, this message translates to:
  /// **'Создайте надежный пароль'**
  String get createSecurePassword;

  /// No description provided for @verifyEmailAddress.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите ваш email адрес'**
  String get verifyEmailAddress;

  /// No description provided for @verificationCodeSent.
  ///
  /// In ru, this message translates to:
  /// **'Мы отправили код подтверждения на ваш email'**
  String get verificationCodeSent;

  /// No description provided for @verificationCode.
  ///
  /// In ru, this message translates to:
  /// **'Код подтверждения'**
  String get verificationCode;

  /// No description provided for @resendCode.
  ///
  /// In ru, this message translates to:
  /// **'Отправить код повторно'**
  String get resendCode;

  /// No description provided for @finish.
  ///
  /// In ru, this message translates to:
  /// **'Завершить'**
  String get finish;

  /// No description provided for @or.
  ///
  /// In ru, this message translates to:
  /// **'ИЛИ'**
  String get or;

  /// No description provided for @profileEditing.
  ///
  /// In ru, this message translates to:
  /// **'Редактирование профиля'**
  String get profileEditing;

  /// No description provided for @changePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Изменить фото'**
  String get changePhoto;

  /// No description provided for @clickIconToChangePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите на значок чтобы поменять фото'**
  String get clickIconToChangePhoto;

  /// No description provided for @firstName.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In ru, this message translates to:
  /// **'Фамилия'**
  String get lastName;

  /// No description provided for @passportNumber.
  ///
  /// In ru, this message translates to:
  /// **'Номер паспорта'**
  String get passportNumber;

  /// No description provided for @dateOfBirth.
  ///
  /// In ru, this message translates to:
  /// **'Дата рождения'**
  String get dateOfBirth;

  /// No description provided for @email.
  ///
  /// In ru, this message translates to:
  /// **'Почта'**
  String get email;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @paymentMethod.
  ///
  /// In ru, this message translates to:
  /// **'Способ оплаты'**
  String get paymentMethod;

  /// No description provided for @bankCardNumber.
  ///
  /// In ru, this message translates to:
  /// **'Номер банковской карты'**
  String get bankCardNumber;

  /// No description provided for @enterCardNumber.
  ///
  /// In ru, this message translates to:
  /// **'Введите номер карты'**
  String get enterCardNumber;

  /// No description provided for @cardholderName.
  ///
  /// In ru, this message translates to:
  /// **'Имя владельца'**
  String get cardholderName;

  /// No description provided for @enterCardholderName.
  ///
  /// In ru, this message translates to:
  /// **'Введите имя владельца'**
  String get enterCardholderName;

  /// No description provided for @expirationDate.
  ///
  /// In ru, this message translates to:
  /// **'Срок действия'**
  String get expirationDate;

  /// No description provided for @mmYY.
  ///
  /// In ru, this message translates to:
  /// **'ММ/ГГ'**
  String get mmYY;

  /// No description provided for @cvv.
  ///
  /// In ru, this message translates to:
  /// **'CVV'**
  String get cvv;

  /// No description provided for @addCard.
  ///
  /// In ru, this message translates to:
  /// **'Добавить карту'**
  String get addCard;

  /// No description provided for @cardAddedSuccessfully.
  ///
  /// In ru, this message translates to:
  /// **'Карта успешно добавлена'**
  String get cardAddedSuccessfully;

  /// No description provided for @failedToAddCard.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось добавить карту'**
  String get failedToAddCard;

  /// No description provided for @pleaseFillInAllFields.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, заполните все поля'**
  String get pleaseFillInAllFields;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In ru, this message translates to:
  /// **'Профиль успешно обновлен'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @failedToUpdateProfile.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось обновить профиль'**
  String get failedToUpdateProfile;

  /// No description provided for @invalidDateFormat.
  ///
  /// In ru, this message translates to:
  /// **'Неверный формат даты'**
  String get invalidDateFormat;

  /// No description provided for @pleaseFillInTheField.
  ///
  /// In ru, this message translates to:
  /// **'Заполните данное поле'**
  String get pleaseFillInTheField;

  /// No description provided for @passportMustContain9Digits.
  ///
  /// In ru, this message translates to:
  /// **'Паспорт должен содержать 9 цифр'**
  String get passportMustContain9Digits;

  /// No description provided for @pleaseChangeSomething.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, измените что-то перед сохранением'**
  String get pleaseChangeSomething;

  /// No description provided for @yourLocation.
  ///
  /// In ru, this message translates to:
  /// **'Ваше местоположение'**
  String get yourLocation;

  /// No description provided for @currentLocation.
  ///
  /// In ru, this message translates to:
  /// **'Текущая локация:'**
  String get currentLocation;

  /// No description provided for @update.
  ///
  /// In ru, this message translates to:
  /// **'Обновить'**
  String get update;

  /// No description provided for @locationNotAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Местоположение недоступно'**
  String get locationNotAvailable;

  /// No description provided for @gettingLocation.
  ///
  /// In ru, this message translates to:
  /// **'Получение местоположения...'**
  String get gettingLocation;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In ru, this message translates to:
  /// **'Разрешение на геолокацию требуется для лучших рекомендаций.'**
  String get locationPermissionDenied;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In ru, this message translates to:
  /// **'Службы геолокации отключены. Пожалуйста, включите их в настройках.'**
  String get locationServiceDisabled;

  /// No description provided for @addressFormat.
  ///
  /// In ru, this message translates to:
  /// **'{city}, {street}, {number}'**
  String addressFormat(String city, String street, String number);

  /// No description provided for @cityPrefix.
  ///
  /// In ru, this message translates to:
  /// **'г.'**
  String get cityPrefix;

  /// No description provided for @streetPrefix.
  ///
  /// In ru, this message translates to:
  /// **'ул.'**
  String get streetPrefix;

  /// No description provided for @enableLocationService.
  ///
  /// In ru, this message translates to:
  /// **'Включить службу геолокации'**
  String get enableLocationService;

  /// No description provided for @buyEsim.
  ///
  /// In ru, this message translates to:
  /// **'Купить eSIM'**
  String get buyEsim;

  /// No description provided for @betterWithSmartTouristPlus.
  ///
  /// In ru, this message translates to:
  /// **'Выгоднее с'**
  String get betterWithSmartTouristPlus;

  /// No description provided for @travel.
  ///
  /// In ru, this message translates to:
  /// **'Путешествие'**
  String get travel;

  /// No description provided for @insurance.
  ///
  /// In ru, this message translates to:
  /// **'Страховка'**
  String get insurance;

  /// No description provided for @in2Minutes.
  ///
  /// In ru, this message translates to:
  /// **'за 2 минуты'**
  String get in2Minutes;

  /// No description provided for @smartTouristPlusMoreThanGuide.
  ///
  /// In ru, this message translates to:
  /// **'SmartTourist+ - больше, чем гид'**
  String get smartTouristPlusMoreThanGuide;

  /// No description provided for @insuranceIn2Minutes.
  ///
  /// In ru, this message translates to:
  /// **'Страховка за 2 минуты'**
  String get insuranceIn2Minutes;

  /// No description provided for @profitableEsimPackages.
  ///
  /// In ru, this message translates to:
  /// **'Выгодные пакеты eSIM'**
  String get profitableEsimPackages;

  /// No description provided for @tryFree.
  ///
  /// In ru, this message translates to:
  /// **'Попробовать бесплатно'**
  String get tryFree;

  /// No description provided for @twoHoursFreeThen2PerDay.
  ///
  /// In ru, this message translates to:
  /// **'2 часа бесплатно, потом \\\$2 в день'**
  String get twoHoursFreeThen2PerDay;

  /// No description provided for @askMeWhereToDineToday.
  ///
  /// In ru, this message translates to:
  /// **'Спроси меня, где лучше поужинать сегодня?'**
  String get askMeWhereToDineToday;

  /// No description provided for @categories.
  ///
  /// In ru, this message translates to:
  /// **'Категории'**
  String get categories;

  /// No description provided for @hotels.
  ///
  /// In ru, this message translates to:
  /// **'Отели'**
  String get hotels;

  /// No description provided for @restaurants.
  ///
  /// In ru, this message translates to:
  /// **'Рестораны'**
  String get restaurants;

  /// No description provided for @tourism.
  ///
  /// In ru, this message translates to:
  /// **'Туризм'**
  String get tourism;

  /// No description provided for @entertainment.
  ///
  /// In ru, this message translates to:
  /// **'Развлечения'**
  String get entertainment;

  /// No description provided for @placesCount.
  ///
  /// In ru, this message translates to:
  /// **'{count} мест'**
  String placesCount(String count);

  /// No description provided for @rating.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг'**
  String get rating;

  /// No description provided for @anyRating.
  ///
  /// In ru, this message translates to:
  /// **'Любой рейтинг'**
  String get anyRating;

  /// No description provided for @priceRange.
  ///
  /// In ru, this message translates to:
  /// **'Ценовой диапазон'**
  String get priceRange;

  /// No description provided for @from.
  ///
  /// In ru, this message translates to:
  /// **'ОТ'**
  String get from;

  /// No description provided for @to.
  ///
  /// In ru, this message translates to:
  /// **'ДО'**
  String get to;

  /// No description provided for @distanceFromMe.
  ///
  /// In ru, this message translates to:
  /// **'Расстояние от меня'**
  String get distanceFromMe;

  /// No description provided for @anyDistance.
  ///
  /// In ru, this message translates to:
  /// **'Любое расстояние'**
  String get anyDistance;

  /// No description provided for @filters.
  ///
  /// In ru, this message translates to:
  /// **'Фильтры'**
  String get filters;

  /// No description provided for @applyFilters.
  ///
  /// In ru, this message translates to:
  /// **'Применить фильтры'**
  String get applyFilters;

  /// No description provided for @categoriesNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Категории не найдены'**
  String get categoriesNotFound;

  /// No description provided for @clickToLoadCategories.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите для загрузки категорий'**
  String get clickToLoadCategories;

  /// No description provided for @searchDirections.
  ///
  /// In ru, this message translates to:
  /// **'Поиск направлений'**
  String get searchDirections;

  /// No description provided for @placesNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Места не найдены'**
  String get placesNotFound;

  /// No description provided for @noName.
  ///
  /// In ru, this message translates to:
  /// **'Без названия'**
  String get noName;

  /// No description provided for @place.
  ///
  /// In ru, this message translates to:
  /// **'Место'**
  String get place;

  /// No description provided for @helpAndFAQDescription.
  ///
  /// In ru, this message translates to:
  /// **'Найдите ответы на свои вопросы или свяжитесь с нашей командой'**
  String get helpAndFAQDescription;

  /// No description provided for @quickLinks.
  ///
  /// In ru, this message translates to:
  /// **'Быстрые ссылки'**
  String get quickLinks;

  /// No description provided for @writeInChat.
  ///
  /// In ru, this message translates to:
  /// **'Написать в чат'**
  String get writeInChat;

  /// No description provided for @contactSupportTeam.
  ///
  /// In ru, this message translates to:
  /// **'Свяжитесь с нашей командой поддержки'**
  String get contactSupportTeam;

  /// No description provided for @reportError.
  ///
  /// In ru, this message translates to:
  /// **'Сообщить об ошибке'**
  String get reportError;

  /// No description provided for @helpUsImproveApp.
  ///
  /// In ru, this message translates to:
  /// **'Помогите нам улучшить приложение'**
  String get helpUsImproveApp;

  /// No description provided for @feedback.
  ///
  /// In ru, this message translates to:
  /// **'Обратная связь'**
  String get feedback;

  /// No description provided for @shareYourOpinion.
  ///
  /// In ru, this message translates to:
  /// **'Поделитесь вашим мнением'**
  String get shareYourOpinion;

  /// No description provided for @popularQuestions.
  ///
  /// In ru, this message translates to:
  /// **'Популярные вопросы'**
  String get popularQuestions;

  /// No description provided for @howToCreateAccount.
  ///
  /// In ru, this message translates to:
  /// **'Как создать аккаунт?'**
  String get howToCreateAccount;

  /// No description provided for @howToCreateAccountAnswer.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите кнопку \"Регистрация\", введите вашу почту и пароль. После подтверждения почты ваш аккаунт готов к использованию.'**
  String get howToCreateAccountAnswer;

  /// No description provided for @howToChangePassword.
  ///
  /// In ru, this message translates to:
  /// **'Как изменить пароль?'**
  String get howToChangePassword;

  /// No description provided for @howToChangePasswordAnswer.
  ///
  /// In ru, this message translates to:
  /// **'Перейдите в Профиль > Настройки > Изменить пароль. Введите текущий пароль и новый пароль дважды для подтверждения.'**
  String get howToChangePasswordAnswer;

  /// No description provided for @howToAddPaymentMethod.
  ///
  /// In ru, this message translates to:
  /// **'Как добавить способ оплаты?'**
  String get howToAddPaymentMethod;

  /// No description provided for @howToAddPaymentMethodAnswer.
  ///
  /// In ru, this message translates to:
  /// **'Перейдите в Профиль > Способ оплаты > Добавить карту. Введите данные карты и сохраните для будущих покупок.'**
  String get howToAddPaymentMethodAnswer;

  /// No description provided for @canCancelBooking.
  ///
  /// In ru, this message translates to:
  /// **'Можно ли отменить бронирование?'**
  String get canCancelBooking;

  /// No description provided for @canCancelBookingAnswer.
  ///
  /// In ru, this message translates to:
  /// **'Да, вы можете отменить бронирование за 24 часа до заезда. Перейдите в историю заказов и выберите \"Отменить\".'**
  String get canCancelBookingAnswer;

  /// No description provided for @howToGetRefund.
  ///
  /// In ru, this message translates to:
  /// **'Как вернуть деньги?'**
  String get howToGetRefund;

  /// No description provided for @howToGetRefundAnswer.
  ///
  /// In ru, this message translates to:
  /// **'Возврат средств обрабатывается автоматически в течение 5-7 рабочих дней на ваш оригинальный способ оплаты после отмены.'**
  String get howToGetRefundAnswer;

  /// No description provided for @couldNotOpenWhatsApp.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть WhatsApp'**
  String get couldNotOpenWhatsApp;

  /// No description provided for @failedToOpenWhatsApp.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка при открытии WhatsApp'**
  String get failedToOpenWhatsApp;

  /// No description provided for @couldNotOpenEmailClient.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть почтовый клиент'**
  String get couldNotOpenEmailClient;

  /// No description provided for @failedToOpenEmailClient.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка при открытии почтового клиента'**
  String get failedToOpenEmailClient;

  /// No description provided for @platformNotSupported.
  ///
  /// In ru, this message translates to:
  /// **'Платформа не поддерживается'**
  String get platformNotSupported;

  /// No description provided for @couldNotOpenStore.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть магазин'**
  String get couldNotOpenStore;

  /// No description provided for @failedToOpenAppStore.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка при открытии магазина приложений'**
  String get failedToOpenAppStore;

  /// No description provided for @requiredFieldError.
  ///
  /// In ru, this message translates to:
  /// **'Заполните данное поле'**
  String get requiredFieldError;

  /// No description provided for @invalidFormatError.
  ///
  /// In ru, this message translates to:
  /// **'Неверный формат'**
  String get invalidFormatError;

  /// No description provided for @minLengthError.
  ///
  /// In ru, this message translates to:
  /// **'Минимум 2 символа'**
  String get minLengthError;

  /// No description provided for @onlyLettersError.
  ///
  /// In ru, this message translates to:
  /// **'Только буквы разрешены'**
  String get onlyLettersError;

  /// No description provided for @reset.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить'**
  String get reset;

  /// No description provided for @locationPermissionDeniedForever.
  ///
  /// In ru, this message translates to:
  /// **'Пожалуйста, включите геолокацию в настройках приложения.'**
  String get locationPermissionDeniedForever;

  /// No description provided for @locationTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Запрос геолокации превысил время ожидания. Проверьте настройки GPS и попробуйте снова.'**
  String get locationTimeout;

  /// No description provided for @locationError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось получить ваше местоположение. Попробуйте снова.'**
  String get locationError;

  /// No description provided for @locationUnknownError.
  ///
  /// In ru, this message translates to:
  /// **'Произошла неизвестная ошибка при получении вашего местоположения.'**
  String get locationUnknownError;

  /// No description provided for @enableLocationPermission.
  ///
  /// In ru, this message translates to:
  /// **'Включить разрешение на геолокацию'**
  String get enableLocationPermission;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
