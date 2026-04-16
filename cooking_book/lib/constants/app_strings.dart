import 'package:flutter/material.dart';

class AppStrings {
  AppStrings(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('en'),
    Locale('uk'),
  ];

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings) ??
        AppStrings(const Locale('en'));
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'CookBook Pro',
      'appSubtitle': 'Your personal recipe collection',
      'loginTitle': 'Sign in',
      'emailLabel': 'Email',
      'passwordLabel': 'Password',
      'rememberMe': 'Remember me',
      'forgotPassword': 'Forgot password?',
      'loginButton': 'Sign in',
      'noAccount': 'No account yet? ',
      'signUpLink': 'Create one',
      'orDivider': 'or',
      'googleButton': 'Google',
      'registerTitle': 'Sign up',
      'createAccount': 'Create your account',
      'firstNameLabel': 'First name',
      'lastNameLabel': 'Last name',
      'confirmPasswordLabel': 'Confirm password',
      'acceptTerms': 'I agree to the Terms of Use',
      'registerButton': 'Create account',
      'haveAccount': 'Already have an account? ',
      'loginLink': 'Sign in',
      'homeNav': 'Home',
      'searchNav': 'Search',
      'addNav': 'Add',
      'favoritesNav': 'Favorites',
      'profileNav': 'Profile',
      'requiredField': 'This field is required',
      'invalidEmail': 'Invalid email format',
      'passwordTooShort': 'Password must be at least 6 characters',
      'passwordsNotMatch': 'Passwords do not match',
      'nameMinLength': 'Name must be at least 2 characters',
      'acceptTermsRequired': 'You need to accept the terms',
      'loginSuccess': 'Successfully signed in!',
      'registerSuccess': 'Registration successful! Please check your email.',
      'passwordResetSent': 'Password reset email was sent',
      'logoutSuccess': 'You have signed out',
      'enterEmailForReset': 'Enter email to reset password',
      'logoutTitle': 'Sign out',
      'logoutConfirm': 'Do you really want to sign out?',
      'cancel': 'Cancel',
      'exit': 'Sign out',
      'searchPlaceholder': 'Search',
      'addRecipePlaceholder': 'Add recipe',
      'favoritesPlaceholder': 'Favorites',
      'settingsPlaceholder': 'Settings',
      'recipeBookTitle': 'Recipe Book',
      'sortNameAsc': 'By name (A-Z)',
      'sortNameDesc': 'By name (Z-A)',
      'sortByRating': 'By rating',
      'sortByCalories': 'By calories',
      'sortByTime': 'By cooking time',
      'searchRecipesHint': 'Search recipes...',
      'allCategory': 'All',
      'breakfastCategory': 'Breakfast',
      'soupsCategory': 'Soups',
      'mainsCategory': 'Main dishes',
      'saladsCategory': 'Salads',
      'dessertsCategory': 'Desserts',
      'errorLoading': 'Loading error',
      'retry': 'Try again',
      'noRecipesFound': 'No recipes found',
      'tryChangeFilters': 'Try changing filters',
      'kcal': 'kcal',
      'addedToFavorites': 'Added to favorites',
      'removedFromFavorites': 'Removed from favorites',
      'timeLabel': 'Time',
      'caloriesLabel': 'Calories',
      'servingsLabel': 'Servings',
      'description': 'Description',
      'ingredientsTab': 'Ingredients',
      'cookingTab': 'Cooking',
      'noIngredients': 'No ingredients provided',
      'noSteps': 'No cooking steps provided',
      'step': 'Step',
      'profileTitle': 'Profile & Settings',
      'profileSubtitle': 'Application settings',
      'appearanceSection': 'Appearance',
      'themeModeLabel': 'Theme mode',
      'themeSystem': 'System',
      'themeLight': 'Light',
      'themeDark': 'Dark',
      'languageSection': 'Language',
      'languageLabel': 'App language',
      'english': 'English',
      'ukrainian': 'Ukrainian',
      'a11ySection': 'Accessibility',
      'highContrastHint': 'Uses platform-adaptive Material 3 colors',
      'profileAvatarA11y': 'User avatar and sign out button',
      'searchPageTitle': 'Search Recipes',
      'searchPageHint': 'Type recipe name, category, ingredient...',
      'favoritesTitle': 'Favorite Recipes',
      'noFavorites': 'No favorite recipes yet',
      'addRecipeTitle': 'Add New Recipe',
      'recipeNameLabel': 'Recipe name',
      'categoryLabel': 'Category',
      'timeLabelInput': 'Cooking time (for example: 30 min)',
      'caloriesLabelInput': 'Calories',
      'photoUrlLabel': 'Photo URL',
      'descriptionLabel': 'Description',
      'ingredientsLabel': 'Ingredients (one per line)',
      'stepsLabel': 'Cooking steps (one per line)',
      'difficultyLabel': 'Difficulty',
      'difficultyEasy': 'Easy',
      'difficultyMedium': 'Medium',
      'difficultyHard': 'Hard',
      'servingsInput': 'Servings',
      'saveRecipeButton': 'Save recipe',
      'recipeAddedSuccess': 'Recipe added successfully',
      'editRecipeTitle': 'Edit Recipe',
      'editRecipe': 'Edit',
      'deleteRecipe': 'Delete',
      'delete': 'Delete',
      'confirmDeleteTitle': 'Delete recipe?',
      'confirmDeleteMessage': 'This action cannot be undone.',
      'updateRecipeButton': 'Update recipe',
      'recipeUpdatedSuccess': 'Recipe updated successfully',
      'recipeDeletedSuccess': 'Recipe deleted successfully',
    },
    'uk': {
      'appTitle': 'CookBook Pro',
      'appSubtitle': 'Ваша кулінарна колекція',
      'loginTitle': 'Вхід',
      'emailLabel': 'Email',
      'passwordLabel': 'Пароль',
      'rememberMe': 'Запам\'ятати мене',
      'forgotPassword': 'Забули пароль?',
      'loginButton': 'Увійти',
      'noAccount': 'Немає акаунту? ',
      'signUpLink': 'Зареєструватися',
      'orDivider': 'або',
      'googleButton': 'Google',
      'registerTitle': 'Реєстрація',
      'createAccount': 'Створіть свій акаунт',
      'firstNameLabel': 'Ім\'я',
      'lastNameLabel': 'Прізвище',
      'confirmPasswordLabel': 'Підтвердження пароля',
      'acceptTerms': 'Я погоджуюся з Умовами використання',
      'registerButton': 'Зареєструватися',
      'haveAccount': 'Вже є акаунт? ',
      'loginLink': 'Увійти',
      'homeNav': 'Головна',
      'searchNav': 'Пошук',
      'addNav': 'Додати',
      'favoritesNav': 'Улюблені',
      'profileNav': 'Профіль',
      'requiredField': 'Це поле обов\'язкове',
      'invalidEmail': 'Невірний формат email',
      'passwordTooShort': 'Пароль має бути мінімум 6 символів',
      'passwordsNotMatch': 'Паролі не співпадають',
      'nameMinLength': 'Ім\'я має містити мінімум 2 символи',
      'acceptTermsRequired': 'Ви маєте погодитися з умовами',
      'loginSuccess': 'Успішний вхід!',
      'registerSuccess': 'Реєстрація успішна! Перевірте email.',
      'passwordResetSent': 'Лист для відновлення надіслано на email',
      'logoutSuccess': 'Ви вийшли з акаунту',
      'enterEmailForReset': 'Введіть email для відновлення пароля',
      'logoutTitle': 'Вихід',
      'logoutConfirm': 'Ви дійсно хочете вийти з акаунту?',
      'cancel': 'Скасувати',
      'exit': 'Вийти',
      'searchPlaceholder': 'Пошук',
      'addRecipePlaceholder': 'Додати рецепт',
      'favoritesPlaceholder': 'Улюблені',
      'settingsPlaceholder': 'Налаштування',
      'recipeBookTitle': 'Книга рецептів',
      'sortNameAsc': 'За назвою (А-Я)',
      'sortNameDesc': 'За назвою (Я-А)',
      'sortByRating': 'За рейтингом',
      'sortByCalories': 'За калоріями',
      'sortByTime': 'За часом приготування',
      'searchRecipesHint': 'Пошук рецептів...',
      'allCategory': 'Всі',
      'breakfastCategory': 'Сніданки',
      'soupsCategory': 'Перші страви',
      'mainsCategory': 'Основні страви',
      'saladsCategory': 'Салати',
      'dessertsCategory': 'Десерти',
      'errorLoading': 'Помилка завантаження',
      'retry': 'Спробувати знову',
      'noRecipesFound': 'Рецептів не знайдено',
      'tryChangeFilters': 'Спробуйте змінити фільтри',
      'kcal': 'ккал',
      'addedToFavorites': 'Додано до улюблених',
      'removedFromFavorites': 'Видалено з улюблених',
      'timeLabel': 'Час',
      'caloriesLabel': 'Калорії',
      'servingsLabel': 'Порцій',
      'description': 'Опис',
      'ingredientsTab': 'Інгредієнти',
      'cookingTab': 'Приготування',
      'noIngredients': 'Інгредієнти не вказані',
      'noSteps': 'Кроки приготування не вказані',
      'step': 'Крок',
      'profileTitle': 'Профіль і налаштування',
      'profileSubtitle': 'Налаштування застосунку',
      'appearanceSection': 'Зовнішній вигляд',
      'themeModeLabel': 'Режим теми',
      'themeSystem': 'Системна',
      'themeLight': 'Світла',
      'themeDark': 'Темна',
      'languageSection': 'Мова',
      'languageLabel': 'Мова застосунку',
      'english': 'Англійська',
      'ukrainian': 'Українська',
      'a11ySection': 'Доступність',
      'highContrastHint': 'Використовуються адаптивні кольори Material 3',
      'profileAvatarA11y': 'Аватар користувача і кнопка виходу',
      'searchPageTitle': 'Пошук рецептів',
      'searchPageHint': 'Введіть назву, категорію, інгредієнт...',
      'favoritesTitle': 'Улюблені рецепти',
      'noFavorites': 'У вас ще немає улюблених рецептів',
      'addRecipeTitle': 'Додати новий рецепт',
      'recipeNameLabel': 'Назва рецепта',
      'categoryLabel': 'Категорія',
      'timeLabelInput': 'Час приготування (наприклад: 30 хв)',
      'caloriesLabelInput': 'Калорії',
      'photoUrlLabel': 'URL фото',
      'descriptionLabel': 'Опис',
      'ingredientsLabel': 'Інгредієнти (кожен з нового рядка)',
      'stepsLabel': 'Кроки приготування (кожен з нового рядка)',
      'difficultyLabel': 'Складність',
      'difficultyEasy': 'Легка',
      'difficultyMedium': 'Середня',
      'difficultyHard': 'Складна',
      'servingsInput': 'Порції',
      'saveRecipeButton': 'Зберегти рецепт',
      'recipeAddedSuccess': 'Рецепт успішно додано',
      'editRecipeTitle': 'Редагувати рецепт',
      'editRecipe': 'Редагувати',
      'deleteRecipe': 'Видалити',
      'delete': 'Видалити',
      'confirmDeleteTitle': 'Видалити рецепт?',
      'confirmDeleteMessage': 'Цю дію неможливо скасувати.',
      'updateRecipeButton': 'Оновити рецепт',
      'recipeUpdatedSuccess': 'Рецепт успішно оновлено',
      'recipeDeletedSuccess': 'Рецепт успішно видалено',
    },
  };

  String _text(String key) {
    final lang =
        _localizedValues[locale.languageCode] ?? _localizedValues['en']!;
    return lang[key] ?? _localizedValues['en']![key] ?? key;
  }

  String get appTitle => _text('appTitle');
  String get appSubtitle => _text('appSubtitle');
  String get loginTitle => _text('loginTitle');
  String get emailLabel => _text('emailLabel');
  String get passwordLabel => _text('passwordLabel');
  String get rememberMe => _text('rememberMe');
  String get forgotPassword => _text('forgotPassword');
  String get loginButton => _text('loginButton');
  String get noAccount => _text('noAccount');
  String get signUpLink => _text('signUpLink');
  String get orDivider => _text('orDivider');
  String get googleButton => _text('googleButton');
  String get registerTitle => _text('registerTitle');
  String get createAccount => _text('createAccount');
  String get firstNameLabel => _text('firstNameLabel');
  String get lastNameLabel => _text('lastNameLabel');
  String get confirmPasswordLabel => _text('confirmPasswordLabel');
  String get acceptTerms => _text('acceptTerms');
  String get registerButton => _text('registerButton');
  String get haveAccount => _text('haveAccount');
  String get loginLink => _text('loginLink');
  String get homeNav => _text('homeNav');
  String get searchNav => _text('searchNav');
  String get addNav => _text('addNav');
  String get favoritesNav => _text('favoritesNav');
  String get profileNav => _text('profileNav');
  String get requiredField => _text('requiredField');
  String get invalidEmail => _text('invalidEmail');
  String get passwordTooShort => _text('passwordTooShort');
  String get passwordsNotMatch => _text('passwordsNotMatch');
  String get nameMinLength => _text('nameMinLength');
  String get acceptTermsRequired => _text('acceptTermsRequired');
  String get loginSuccess => _text('loginSuccess');
  String get registerSuccess => _text('registerSuccess');
  String get passwordResetSent => _text('passwordResetSent');
  String get logoutSuccess => _text('logoutSuccess');
  String get enterEmailForReset => _text('enterEmailForReset');
  String get logoutTitle => _text('logoutTitle');
  String get logoutConfirm => _text('logoutConfirm');
  String get cancel => _text('cancel');
  String get exit => _text('exit');
  String get searchPlaceholder => _text('searchPlaceholder');
  String get addRecipePlaceholder => _text('addRecipePlaceholder');
  String get favoritesPlaceholder => _text('favoritesPlaceholder');
  String get settingsPlaceholder => _text('settingsPlaceholder');
  String get recipeBookTitle => _text('recipeBookTitle');
  String get sortNameAsc => _text('sortNameAsc');
  String get sortNameDesc => _text('sortNameDesc');
  String get sortByRating => _text('sortByRating');
  String get sortByCalories => _text('sortByCalories');
  String get sortByTime => _text('sortByTime');
  String get searchRecipesHint => _text('searchRecipesHint');
  String get allCategory => _text('allCategory');
  String get breakfastCategory => _text('breakfastCategory');
  String get soupsCategory => _text('soupsCategory');
  String get mainsCategory => _text('mainsCategory');
  String get saladsCategory => _text('saladsCategory');
  String get dessertsCategory => _text('dessertsCategory');
  String get errorLoading => _text('errorLoading');
  String get retry => _text('retry');
  String get noRecipesFound => _text('noRecipesFound');
  String get tryChangeFilters => _text('tryChangeFilters');
  String get kcal => _text('kcal');
  String get addedToFavorites => _text('addedToFavorites');
  String get removedFromFavorites => _text('removedFromFavorites');
  String get timeLabel => _text('timeLabel');
  String get caloriesLabel => _text('caloriesLabel');
  String get servingsLabel => _text('servingsLabel');
  String get description => _text('description');
  String get ingredientsTab => _text('ingredientsTab');
  String get cookingTab => _text('cookingTab');
  String get noIngredients => _text('noIngredients');
  String get noSteps => _text('noSteps');
  String get step => _text('step');
  String get profileTitle => _text('profileTitle');
  String get profileSubtitle => _text('profileSubtitle');
  String get appearanceSection => _text('appearanceSection');
  String get themeModeLabel => _text('themeModeLabel');
  String get themeSystem => _text('themeSystem');
  String get themeLight => _text('themeLight');
  String get themeDark => _text('themeDark');
  String get languageSection => _text('languageSection');
  String get languageLabel => _text('languageLabel');
  String get english => _text('english');
  String get ukrainian => _text('ukrainian');
  String get a11ySection => _text('a11ySection');
  String get highContrastHint => _text('highContrastHint');
  String get profileAvatarA11y => _text('profileAvatarA11y');
  String get searchPageTitle => _text('searchPageTitle');
  String get searchPageHint => _text('searchPageHint');
  String get favoritesTitle => _text('favoritesTitle');
  String get noFavorites => _text('noFavorites');
  String get addRecipeTitle => _text('addRecipeTitle');
  String get recipeNameLabel => _text('recipeNameLabel');
  String get categoryLabel => _text('categoryLabel');
  String get timeLabelInput => _text('timeLabelInput');
  String get caloriesLabelInput => _text('caloriesLabelInput');
  String get photoUrlLabel => _text('photoUrlLabel');
  String get descriptionLabel => _text('descriptionLabel');
  String get ingredientsLabel => _text('ingredientsLabel');
  String get stepsLabel => _text('stepsLabel');
  String get difficultyLabel => _text('difficultyLabel');
  String get difficultyEasy => _text('difficultyEasy');
  String get difficultyMedium => _text('difficultyMedium');
  String get difficultyHard => _text('difficultyHard');
  String get servingsInput => _text('servingsInput');
  String get saveRecipeButton => _text('saveRecipeButton');
  String get recipeAddedSuccess => _text('recipeAddedSuccess');
  String get editRecipeTitle => _text('editRecipeTitle');
  String get editRecipe => _text('editRecipe');
  String get deleteRecipe => _text('deleteRecipe');
  String get delete => _text('delete');
  String get confirmDeleteTitle => _text('confirmDeleteTitle');
  String get confirmDeleteMessage => _text('confirmDeleteMessage');
  String get updateRecipeButton => _text('updateRecipeButton');
  String get recipeUpdatedSuccess => _text('recipeUpdatedSuccess');
  String get recipeDeletedSuccess => _text('recipeDeletedSuccess');
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppStrings.supportedLocales
        .map((l) => l.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<AppStrings> load(Locale locale) async => AppStrings(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppStrings> old) => false;
}
