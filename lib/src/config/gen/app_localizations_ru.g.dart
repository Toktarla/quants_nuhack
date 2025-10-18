// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get language => 'Язык';

  @override
  String get chooseLanguage => 'Выберите язык';

  @override
  String get initializationFailed => 'Инициализация завершилась с ошибкой';

  @override
  String get backToHome => 'Вернуться на главную страницу';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get error => 'Ошибка';

  @override
  String errorType(String error) {
    return 'Тип ошибки: $error';
  }

  @override
  String get registrationError =>
      'Произошла ошибка при регистрации. Пожалуйста, попробуйте ещё раз.';

  @override
  String get continueWithGoogle => 'Продолжить с Google';

  @override
  String get googleSignInFailed =>
      'Не удалось войти в Google. Попробуйте ещё раз.';

  @override
  String get retry => 'Retry';

  @override
  String get sos => 'SOS';

  @override
  String get emergencyServicesKazakhstan => 'Экстренные службы Казахстана';

  @override
  String get mchs => 'МЧС';

  @override
  String get unifiedEmergencyServiceDescription =>
      'Единая служба экстренного реагирования. Пожар, ДТП, преступления, медицинская помощь.';

  @override
  String get police => 'Полиция';

  @override
  String get policeDescription =>
      'Преступления, кражи, нарушение общественного порядка.';

  @override
  String get ambulance => 'Скорая помощь';

  @override
  String get ambulanceDescription =>
      'Медицинская экстренная помощь, травмы, отравления.';

  @override
  String get fireService => 'Пожарная служба';

  @override
  String get fireServiceDescription => 'Пожары, задымления, аварии с газом.';

  @override
  String get gasEmergency => 'Аварийная газовая';

  @override
  String get gasEmergencyDescription =>
      'Утечки газа, запах газа, аварии газопроводов.';

  @override
  String get qrCodeForCheckIn => 'QR-код для заселения';

  @override
  String get showThisCodeAtReception =>
      'Покажите этот код на ресепшене для\nбыстрого заселения';

  @override
  String get saveScreenshotOrShowToAdmin =>
      'Сохраните скриншот или покажите экран администратору';

  @override
  String get reservationConfirmed => 'Бронирование подтверждено';

  @override
  String get readyForCheckIn => 'Готово к заселению';

  @override
  String get importantInformation => 'Важная информация';

  @override
  String get checkInOutTimeInfo => 'Заселение с 14:00, выселение до 12:00';

  @override
  String get idRequiredInfo =>
      'При заселении потребуется документ, удостоверяющий личность';

  @override
  String get scanIssuesContactAdmin =>
      'При проблемах со сканированием обратитесь к администратору';

  @override
  String get hotelKazakhstan => 'Отель Kazakhstan';

  @override
  String get requiredField => 'Обязательное поле';

  @override
  String get luxRoomTwoAdults => 'Люкс номер • 2 взрослых';

  @override
  String get checkIn => 'Заезд';

  @override
  String get checkOut => 'Выезд';

  @override
  String get nights => 'Ночей';

  @override
  String get guests => 'Гостей';

  @override
  String get contact => 'Связаться';

  @override
  String get whatsappBookingMessage =>
      'Здравствуйте, пишу по поводу бронирования из приложения Smart Tourist.';

  @override
  String get route => 'Маршрут';

  @override
  String get settings => 'Настройки';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutFromAccount => 'Выйти из аккаунта';

  @override
  String get citizenship => 'Гражданство';

  @override
  String get activeUntil => 'Активна до';

  @override
  String get orderHistory => 'История заказов';

  @override
  String get package => 'пакет';

  @override
  String get sep => 'сен';

  @override
  String get active => 'Активен';

  @override
  String get travelInsurance => 'Туристическая страховка';

  @override
  String get includedInSubscription => 'Включена в подписку';

  @override
  String get completed => 'Завершен';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get support => 'Поддержка';

  @override
  String get helpAndFAQ => 'Помощь и FAQ';

  @override
  String get notifications => 'Уведомления';

  @override
  String get enabled => 'Включены';

  @override
  String get disabled => 'Отключены';

  @override
  String get failedToEnableNotifications =>
      'Сначала включите уведомления в настройках приложения.';

  @override
  String get errorOccurred => 'Произошла ошибка';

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
  String get onboarding1Title => 'Полезные сервисы под рукой';

  @override
  String get onboarding1Subtitle =>
      'Интернет, страховка, карта и помощь в одном приложении';

  @override
  String get onboarding2Title => 'Добро пожаловать в Казахстан!';

  @override
  String get onboarding2Subtitle =>
      'Smart Tourist — ваш персональный цифровой гид по Казахстану';

  @override
  String get onboarding3Title => 'Экономьте и путешествуйте спокойно.';

  @override
  String get onboarding3Subtitle =>
      'Подписка - интернет дешевле и страховка за минуты';

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далее';

  @override
  String get done => 'Завершить';

  @override
  String get start => 'Начать';

  @override
  String get createAccountToAccessAllFeatures =>
      'Создайте аккаунт, чтобы получить\nдоступ ко всем функциям приложения';

  @override
  String get fillContactsForSecurity =>
      'Заполните контактные данные\nдля безопасности вашего аккаунта';

  @override
  String get lastStepUploadProfilePhoto =>
      'Последний штрих —\nзагрузите фото профиля';

  @override
  String get enterOtpFromSms =>
      'Пожалуйста, введите одноразовый код, отправленный вам в SMS, чтобы продолжить';

  @override
  String get enterLastName => 'Введите фамилию';

  @override
  String get enterFirstName => 'Введите имя';

  @override
  String get middleNameOptional => 'Отчество (при наличии)';

  @override
  String get enterMiddleName => 'Введите отчество';

  @override
  String get haveAccountQuestion => 'У вас есть аккаунт? ';

  @override
  String get login => 'Войти';

  @override
  String get phoneNumber => 'Номер телефона';

  @override
  String get enterPhoneNumber => 'Введите номер телефона';

  @override
  String get enterEmail => 'Введите email';

  @override
  String get enterPassportNumber => 'Введите номер';

  @override
  String get selectDateOfBirth => 'Выберите дату рождения';

  @override
  String get noAccountQuestion => 'У вас нет аккаунта?';

  @override
  String get registration => 'Регистрация';

  @override
  String get addPhoto => 'Добавить фото';

  @override
  String get enterSixDigitCode => 'Введите 6-значный код';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get search => 'Поиск';

  @override
  String get nearby => 'Рядом';

  @override
  String get open => 'Открыто';

  @override
  String get open24Hours => 'Круглосуточно';

  @override
  String get highRating => 'Высокий рейтинг';

  @override
  String get restaurantsDescription => 'Места, где вкус — на первом месте';

  @override
  String get tourismDescription => 'Откройте красоты и историю нашего города';

  @override
  String get aul => 'Aul';

  @override
  String get aulDescription => 'Ресторан, Астана';

  @override
  String get bellaCiao => 'Bella Ciao';

  @override
  String get bellaCiaoDescription => 'Ресторан, Астана';

  @override
  String get khanShatyr => 'Хан Шатыр';

  @override
  String get khanShatyrDescription => 'Торгово-развлекательный центр';

  @override
  String get botanicalGarden => 'Ботанический сад';

  @override
  String get botanicalGardenDescription => 'Парк, Астана';

  @override
  String get baiterekSquare => 'Площадь Бәйтерек';

  @override
  String get baiterekSquareDescription => 'Достопримечательность, Астана';

  @override
  String get linearPark => 'Линейный парк';

  @override
  String get linearParkDescription => 'Парк, Астана';

  @override
  String get km => 'км';

  @override
  String get tenge => '₸';

  @override
  String moreThanCountPlaces(String count) {
    return 'Более $count мест';
  }

  @override
  String get worldCuisine => 'Кухня мира';

  @override
  String get view => 'Смотреть';

  @override
  String get searchHint => 'Поиск';

  @override
  String get loading => 'Загрузка...';

  @override
  String get coordinates => 'Координаты';

  @override
  String get refresh => 'Обновить';

  @override
  String get favoritesEmptyMessage => 'Здесь будут избранные\nвами заведения';

  @override
  String get welcomeMessage => 'Добро пожаловать!';

  @override
  String get aiAssistantDescription =>
      'Я ваш персональный помощник по Казахстану. Задавайте вопросы о достопримечательностях, ресторанах, отелях и многом другом!';

  @override
  String get cafes => 'Кафе';

  @override
  String get routes => 'Маршруты';

  @override
  String get writeYourQuestion => 'Напишите ваш вопрос...';

  @override
  String get kevin => 'Кевин';

  @override
  String get july2025 => 'июль 2025 г.';

  @override
  String get reviewText =>
      'Самое прекрасное местоположение, дружелюбный персонал. Вкуснейшие и разнообразные завтраки. Отдельная благодарность менеджеру Вали за помощь на всех этапах проживания, от бронирования до отъезда';

  @override
  String get august5 => '5 авг';

  @override
  String get august8 => '8 авг';

  @override
  String get nights3 => '3';

  @override
  String get guests2 => '2';

  @override
  String get comingSoon => 'Скоро';

  @override
  String get symphonyConcert => 'Симфонический концерт';

  @override
  String get augustDate => 'августа, 19:00';

  @override
  String get buyTickets => 'Купить билеты';

  @override
  String get home => 'Главная';

  @override
  String get aiChat => 'AI-чат';

  @override
  String get qr => 'QR';

  @override
  String get favorites => 'Избранное';

  @override
  String get profile => 'Профиль';

  @override
  String get filterByPrice => 'Фильтр по цене';

  @override
  String get filterByRating => 'Фильтр по рейтингу';

  @override
  String get filterByDestination => 'Фильтр по направлению';

  @override
  String get cloudy => 'Облачно';

  @override
  String get astana => 'Астана';

  @override
  String get geolocationServicesDisabled => 'Службы геолокации отключены';

  @override
  String get geolocationPermissionDenied =>
      'Разрешение на доступ к геолокации отклонено';

  @override
  String get geolocationPermissionPermanentlyDenied =>
      'Доступ к геолокации навсегда запрещён';

  @override
  String get locationServiceDisabledMessage =>
      'Пожалуйста, включите службы геолокации, чтобы видеть ваше текущее местоположение на карте.';

  @override
  String get locationPermissionRequired => 'Требуется разрешение на геолокацию';

  @override
  String get locationPermissionRequiredMessage =>
      'Это приложение нуждается в разрешении на геолокацию для отображения вашего текущего местоположения на карте.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get venue => 'Заведение';

  @override
  String get map => 'Карта';

  @override
  String get guestsChoice => 'Выбор гостей';

  @override
  String get designHotelDescription =>
      'Этот дизайн-отель расположен в 5 км от выставочного центра «Атакент» в городе Алматы. К услугам гостей стильные номера с великолепным видом, бесплатный Wi-Fi и круглосуточный ресторан европейской и турецкой кухни. С высоты отеля открываются виды на Алматы и горы Алатау. Номера и люксы 4-звездочного отеля «Казахстан» оборудованы телевизором со спутниковыми каналами и кондиционером. Везде установлены звукоизолированные окна.';

  @override
  String get location => 'Расположение';

  @override
  String get astanaKazakhstan => 'Астана, Казахстан';

  @override
  String get top10Hotels => 'Входит в топ-10 отелей';

  @override
  String get ownKitchen => 'Своя кухня';

  @override
  String get moreDetails => 'Подробнее';

  @override
  String reviews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count \nотзывов',
      one: '$count \nотзыв',
    );
    return '$_temp0';
  }

  @override
  String get contactInformation => 'Контактная информация';

  @override
  String get mail => 'Почта';

  @override
  String get phone => 'Телефон';

  @override
  String get birthDate => 'Дата рождения';

  @override
  String get passportData => 'Паспортные данные';

  @override
  String get confidential => 'Конфиденциально';

  @override
  String get passportNumberCard => 'Номер паспорта';

  @override
  String get passportInfoProtection =>
      'Данная информация видна только вам и защищена шифрованием';

  @override
  String get kazakhstan => 'Казахстан';

  @override
  String get somethingWentWrong => 'Что-то пошло не так';

  @override
  String get notFound => 'Ничего не найдено';

  @override
  String get noPassportNumber => 'Нет номера паспорта';

  @override
  String get checkingData => 'Проверяем данные...';

  @override
  String get creatingAccount => 'Создаем аккаунт...';

  @override
  String get continueAsGuest => 'Продолжить как гость';

  @override
  String get guest => 'Гость';

  @override
  String get loginToAccount => 'Войти в аккаунт';

  @override
  String get registerForFavoritesAccess =>
      'Зарегистрируйтесь для доступа к избранному';

  @override
  String get youAreLoggedInAsGuest => 'Вы вошли как гость';

  @override
  String get registerForFullProfileAccess =>
      'Зарегистрируйтесь для полного доступа к профилю';

  @override
  String get selectUserType => 'Выберите тип пользователя';

  @override
  String get selectUserTypeSubtitle =>
      'Выберите вариант, который лучше всего вас описывает';

  @override
  String get iAmTourist => 'Я турист (иностранец)';

  @override
  String get iAmResident => 'Я гражданин Казахстана';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String get selectLanguageSubtitle =>
      'Выберите предпочитаемый язык для наилучшего восприятия';

  @override
  String get password => 'Пароль';

  @override
  String get enterPassword => 'Введите пароль';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get confirmPasswordHint => 'Подтвердите пароль';

  @override
  String get noAccountYet => 'Нет учётной записи? ';

  @override
  String get noPendingRegistrationError =>
      'Ошибка: Ожидающая регистрация не найдена. Пожалуйста, попробуйте зарегистрироваться снова.';

  @override
  String get passwordRequired => 'Пароль обязателен';

  @override
  String get passwordMinLength => 'Пароль должен содержать минимум 8 символов';

  @override
  String get passwordMustContainDigit =>
      'Пароль должен содержать хотя бы одну цифру';

  @override
  String get pleaseConfirmPassword => 'Пожалуйста, подтвердите пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get createSecurePassword => 'Создайте надежный пароль';

  @override
  String get verifyEmailAddress => 'Подтвердите ваш email адрес';

  @override
  String get verificationCodeSent =>
      'Мы отправили код подтверждения на ваш email';

  @override
  String get verificationCode => 'Код подтверждения';

  @override
  String get resendCode => 'Отправить код повторно';

  @override
  String get finish => 'Завершить';

  @override
  String get or => 'ИЛИ';

  @override
  String get profileEditing => 'Редактирование профиля';

  @override
  String get changePhoto => 'Изменить фото';

  @override
  String get clickIconToChangePhoto => 'Нажмите на значок чтобы поменять фото';

  @override
  String get firstName => 'Имя';

  @override
  String get lastName => 'Фамилия';

  @override
  String get passportNumber => 'Номер паспорта';

  @override
  String get dateOfBirth => 'Дата рождения';

  @override
  String get email => 'Почта';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get paymentMethod => 'Способ оплаты';

  @override
  String get bankCardNumber => 'Номер банковской карты';

  @override
  String get enterCardNumber => 'Введите номер карты';

  @override
  String get cardholderName => 'Имя владельца';

  @override
  String get enterCardholderName => 'Введите имя владельца';

  @override
  String get expirationDate => 'Срок действия';

  @override
  String get mmYY => 'ММ/ГГ';

  @override
  String get cvv => 'CVV';

  @override
  String get addCard => 'Добавить карту';

  @override
  String get cardAddedSuccessfully => 'Карта успешно добавлена';

  @override
  String get failedToAddCard => 'Не удалось добавить карту';

  @override
  String get pleaseFillInAllFields => 'Пожалуйста, заполните все поля';

  @override
  String get profileUpdatedSuccessfully => 'Профиль успешно обновлен';

  @override
  String get failedToUpdateProfile => 'Не удалось обновить профиль';

  @override
  String get invalidDateFormat => 'Неверный формат даты';

  @override
  String get pleaseFillInTheField => 'Заполните данное поле';

  @override
  String get passportMustContain9Digits => 'Паспорт должен содержать 9 цифр';

  @override
  String get pleaseChangeSomething =>
      'Пожалуйста, измените что-то перед сохранением';

  @override
  String get yourLocation => 'Ваше местоположение';

  @override
  String get currentLocation => 'Текущая локация:';

  @override
  String get update => 'Обновить';

  @override
  String get locationNotAvailable => 'Местоположение недоступно';

  @override
  String get gettingLocation => 'Получение местоположения...';

  @override
  String get locationPermissionDenied =>
      'Разрешение на геолокацию требуется для лучших рекомендаций.';

  @override
  String get locationServiceDisabled =>
      'Службы геолокации отключены. Пожалуйста, включите их в настройках.';

  @override
  String addressFormat(String city, String street, String number) {
    return '$city, $street, $number';
  }

  @override
  String get cityPrefix => 'г.';

  @override
  String get streetPrefix => 'ул.';

  @override
  String get enableLocationService => 'Включить службу геолокации';

  @override
  String get buyEsim => 'Купить eSIM';

  @override
  String get betterWithSmartTouristPlus => 'Выгоднее с';

  @override
  String get travel => 'Путешествие';

  @override
  String get insurance => 'Страховка';

  @override
  String get in2Minutes => 'за 2 минуты';

  @override
  String get smartTouristPlusMoreThanGuide => 'SmartTourist+ - больше, чем гид';

  @override
  String get insuranceIn2Minutes => 'Страховка за 2 минуты';

  @override
  String get profitableEsimPackages => 'Выгодные пакеты eSIM';

  @override
  String get tryFree => 'Попробовать бесплатно';

  @override
  String get twoHoursFreeThen2PerDay => '2 часа бесплатно, потом \\\$2 в день';

  @override
  String get askMeWhereToDineToday =>
      'Спроси меня, где лучше поужинать сегодня?';

  @override
  String get categories => 'Категории';

  @override
  String get hotels => 'Отели';

  @override
  String get restaurants => 'Рестораны';

  @override
  String get tourism => 'Туризм';

  @override
  String get entertainment => 'Развлечения';

  @override
  String placesCount(String count) {
    return '$count мест';
  }

  @override
  String get rating => 'Рейтинг';

  @override
  String get anyRating => 'Любой рейтинг';

  @override
  String get priceRange => 'Ценовой диапазон';

  @override
  String get from => 'ОТ';

  @override
  String get to => 'ДО';

  @override
  String get distanceFromMe => 'Расстояние от меня';

  @override
  String get anyDistance => 'Любое расстояние';

  @override
  String get filters => 'Фильтры';

  @override
  String get applyFilters => 'Применить фильтры';

  @override
  String get categoriesNotFound => 'Категории не найдены';

  @override
  String get clickToLoadCategories => 'Нажмите для загрузки категорий';

  @override
  String get searchDirections => 'Поиск направлений';

  @override
  String get placesNotFound => 'Места не найдены';

  @override
  String get noName => 'Без названия';

  @override
  String get place => 'Место';

  @override
  String get helpAndFAQDescription =>
      'Найдите ответы на свои вопросы или свяжитесь с нашей командой';

  @override
  String get quickLinks => 'Быстрые ссылки';

  @override
  String get writeInChat => 'Написать в чат';

  @override
  String get contactSupportTeam => 'Свяжитесь с нашей командой поддержки';

  @override
  String get reportError => 'Сообщить об ошибке';

  @override
  String get helpUsImproveApp => 'Помогите нам улучшить приложение';

  @override
  String get feedback => 'Обратная связь';

  @override
  String get shareYourOpinion => 'Поделитесь вашим мнением';

  @override
  String get popularQuestions => 'Популярные вопросы';

  @override
  String get howToCreateAccount => 'Как создать аккаунт?';

  @override
  String get howToCreateAccountAnswer =>
      'Нажмите кнопку \"Регистрация\", введите вашу почту и пароль. После подтверждения почты ваш аккаунт готов к использованию.';

  @override
  String get howToChangePassword => 'Как изменить пароль?';

  @override
  String get howToChangePasswordAnswer =>
      'Перейдите в Профиль > Настройки > Изменить пароль. Введите текущий пароль и новый пароль дважды для подтверждения.';

  @override
  String get howToAddPaymentMethod => 'Как добавить способ оплаты?';

  @override
  String get howToAddPaymentMethodAnswer =>
      'Перейдите в Профиль > Способ оплаты > Добавить карту. Введите данные карты и сохраните для будущих покупок.';

  @override
  String get canCancelBooking => 'Можно ли отменить бронирование?';

  @override
  String get canCancelBookingAnswer =>
      'Да, вы можете отменить бронирование за 24 часа до заезда. Перейдите в историю заказов и выберите \"Отменить\".';

  @override
  String get howToGetRefund => 'Как вернуть деньги?';

  @override
  String get howToGetRefundAnswer =>
      'Возврат средств обрабатывается автоматически в течение 5-7 рабочих дней на ваш оригинальный способ оплаты после отмены.';

  @override
  String get couldNotOpenWhatsApp => 'Не удалось открыть WhatsApp';

  @override
  String get failedToOpenWhatsApp => 'Ошибка при открытии WhatsApp';

  @override
  String get couldNotOpenEmailClient => 'Не удалось открыть почтовый клиент';

  @override
  String get failedToOpenEmailClient => 'Ошибка при открытии почтового клиента';

  @override
  String get platformNotSupported => 'Платформа не поддерживается';

  @override
  String get couldNotOpenStore => 'Не удалось открыть магазин';

  @override
  String get failedToOpenAppStore => 'Ошибка при открытии магазина приложений';

  @override
  String get requiredFieldError => 'Заполните данное поле';

  @override
  String get invalidFormatError => 'Неверный формат';

  @override
  String get minLengthError => 'Минимум 2 символа';

  @override
  String get onlyLettersError => 'Только буквы разрешены';

  @override
  String get reset => 'Сбросить';

  @override
  String get locationPermissionDeniedForever =>
      'Пожалуйста, включите геолокацию в настройках приложения.';

  @override
  String get locationTimeout =>
      'Запрос геолокации превысил время ожидания. Проверьте настройки GPS и попробуйте снова.';

  @override
  String get locationError =>
      'Не удалось получить ваше местоположение. Попробуйте снова.';

  @override
  String get locationUnknownError =>
      'Произошла неизвестная ошибка при получении вашего местоположения.';

  @override
  String get enableLocationPermission => 'Включить разрешение на геолокацию';
}
