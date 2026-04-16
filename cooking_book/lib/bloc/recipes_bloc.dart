// bloc/recipes_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'recipes_event.dart';
import 'recipes_state.dart';
import '../models/recipe.dart';
import '../services/recipe_storage_service.dart';

class RecipesBloc extends Bloc<RecipesEvent, RecipesState> {
  // Початковий стан
  RecipesBloc({
    RecipeStorageService? storageService,
    Duration refreshDelay = const Duration(seconds: 1),
    Duration sortDelay = const Duration(milliseconds: 300),
  })  : _storageService = storageService ?? RecipeStorageService(),
        _refreshDelay = refreshDelay,
        _sortDelay = sortDelay,
        super(
          RecipesDataState(
            data: const [],
            allRecipes: const [],
            favoriteRecipeIds: const <String>{},
            userRecipeIds: const <String>{},
          ),
        ) {
    on<RefreshRecipesEvent>(_onRefreshRecipesEvent);
    on<SearchRecipesEvent>(_onSearchRecipesEvent);
    on<FilterByCategoryEvent>(_onFilterByCategoryEvent);
    on<SortRecipesEvent>(_onSortRecipesEvent);
    on<AddRecipeEvent>(_onAddRecipeEvent);
    on<UpdateRecipeEvent>(_onUpdateRecipeEvent);
    on<DeleteRecipeEvent>(_onDeleteRecipeEvent);
    on<ToggleFavoriteEvent>(_onToggleFavoriteEvent);
  }

  // Статичні дані рецептів (hardcoded)
  final List<Recipe> _baseRecipes = [
    Recipe(
      id: '1',
      name: 'Борщ український',
      category: 'Перші страви',
      time: '90 хв',
      calories: 320,
      rating: 4.8,
      emoji: '🥣',
      difficulty: 'Середня',
      servings: 6,
      description:
          'Класичний український борщ з м\'ясом, буряком та капустою. Ідеально підходить для сімейного обіду.',
      ingredients: [
        'Яловичина - 500 г',
        'Буряк - 2 шт',
        'Капуста - 300 г',
        'Картопля - 3 шт',
        'Морква - 1 шт',
        'Цибуля - 1 шт',
        'Томатна паста - 2 ст.л.',
        'Часник - 3 зубчики',
        'Сметана для подачі',
      ],
      steps: [
        'Відваріть м\'ясо до готовності (1-1,5 години)',
        'Натріть буряк на крупній тертці',
        'Нашаткуйте капусту тонкою соломкою',
        'Почистіть і наріжте кубиками картоплю',
        'Зробіть зажарку з моркви, цибулі та томатної пасти',
        'Додайте овочі до бульйону в правильній послідовності',
        'Варіть ще 20-30 хвилин до готовності овочів',
        'Подавайте зі сметаною та часниковими пампушками',
      ],
    ),
    Recipe(
      id: '2',
      name: 'Млинці з м\'ясом',
      category: 'Основні страви',
      time: '60 хв',
      calories: 280,
      rating: 4.6,
      emoji: '🥞',
      difficulty: 'Середня',
      servings: 4,
      description:
          'Тонкі млинці з соковитою м\'ясною начинкою. Смачно і ситно!',
      ingredients: [
        'Молоко - 500 мл',
        'Яйця - 3 шт',
        'Борошно - 300 г',
        'Фарш м\'ясний - 400 г',
        'Цибуля - 2 шт',
        'Сіль, перець за смаком',
        'Олія для смаження',
      ],
      steps: [
        'Приготуйте тісто: змішайте молоко, яйця, борошно',
        'Засмажте м\'ясну начинку з цибулею',
        'Випікайте тонкі млинці на розігрітій сковороді',
        'Покладіть начинку на кожен млинець і загорніть',
        'За бажанням, запечіть млинці в духовці',
      ],
    ),
    Recipe(
      id: '3',
      name: 'Салат Цезар',
      category: 'Салати',
      time: '20 хв',
      calories: 250,
      rating: 4.7,
      emoji: '🥗',
      difficulty: 'Легка',
      servings: 2,
      description:
          'Класичний салат Цезар з курячим філе, хрусткими грінками та пармезаном.',
      ingredients: [
        'Куряче філе - 300 г',
        'Салат Романо - 1 пучок',
        'Пармезан - 50 г',
        'Білий хліб - 100 г',
        'Часник - 2 зубчики',
        'Соус Цезар - 4 ст.л.',
        'Оливкова олія - 3 ст.л.',
      ],
      steps: [
        'Обсмажте куряче філе і наріжте смужками',
        'Приготуйте грінки: нарізані кубики хліба підсмажте з часником',
        'Порвіть листя салату руками',
        'Змішайте всі інгредієнти',
        'Додайте соус Цезар і тертий пармезан',
        'Перемішайте і подавайте негайно',
      ],
    ),
    Recipe(
      id: '4',
      name: 'Тірамісу',
      category: 'Десерти',
      time: '30 хв + 4 год охолодження',
      calories: 450,
      rating: 4.9,
      emoji: '🍰',
      difficulty: 'Середня',
      servings: 8,
      description:
          'Італійський десерт з ніжним кремом маскарпоне, печивом савоярді та кавою.',
      ingredients: [
        'Маскарпоне - 500 г',
        'Печиво Савоярді - 300 г',
        'Яйця - 4 шт',
        'Цукор - 100 г',
        'Міцна кава - 300 мл',
        'Какао-порошок',
        'Лікер Амаретто - 50 мл (опціонально)',
      ],
      steps: [
        'Приготуйте міцну каву і охолодіть',
        'Збийте жовтки з цукром до білої маси',
        'Додайте маскарпоне і обережно перемішайте',
        'Збийте білки в міцну піну і введіть в крем',
        'Швидко змочіть печиво в каві',
        'Викладайте шарами: печиво, крем, печиво, крем',
        'Посипте какао-порошком',
        'Охолоджуйте в холодильнику мінімум 4 години',
      ],
    ),
    Recipe(
      id: '5',
      name: 'Омлет з овочами',
      category: 'Сніданки',
      time: '15 хв',
      calories: 180,
      rating: 4.5,
      emoji: '🍳',
      difficulty: 'Легка',
      servings: 2,
      description: 'Легкий і корисний сніданок з яєць та свіжих овочів.',
      ingredients: [
        'Яйця - 4 шт',
        'Молоко - 50 мл',
        'Помідори - 1 шт',
        'Болгарський перець - 1/2 шт',
        'Цибуля зелена - пучок',
        'Сир тертий - 50 г',
        'Сіль, перець за смаком',
        'Масло вершкове - 20 г',
      ],
      steps: [
        'Збийте яйця з молоком',
        'Наріжте овочі дрібними кубиками',
        'Підсмажте овочі на маслі',
        'Залийте яєчною сумішшю',
        'Посипте сиром і накрийте кришкою',
        'Готуйте 5-7 хвилин до готовності',
      ],
    ),
    Recipe(
      id: '6',
      name: 'Вареники з картоплею',
      category: 'Основні страви',
      time: '120 хв',
      calories: 340,
      rating: 4.8,
      emoji: '🥟',
      difficulty: 'Складна',
      servings: 6,
      description:
          'Традиційні українські вареники з картопляною начинкою та цибулею.',
      ingredients: [
        'Борошно - 500 г',
        'Вода - 250 мл',
        'Яйце - 1 шт',
        'Картопля - 1 кг',
        'Цибуля - 3 шт',
        'Масло вершкове - 100 г',
        'Сіль за смаком',
        'Сметана для подачі',
      ],
      steps: [
        'Замісіть тісто з борошна, води, яйця та солі',
        'Відваріть картоплю і зробіть пюре',
        'Підсмажте цибулю і додайте до пюре',
        'Розкатайте тісто і виріжте кружечки',
        'Покладіть начинку і заліпіть краї',
        'Відваріть вареники у киплячій воді 5-7 хвилин',
        'Подавайте зі сметаною та підсмаженою цибулею',
      ],
    ),
    Recipe(
      id: '7',
      name: 'Грецький салат',
      category: 'Салати',
      time: '10 хв',
      calories: 200,
      rating: 4.6,
      emoji: '🥒',
      difficulty: 'Легка',
      servings: 4,
      description: 'Свіжий середземноморський салат з фетою та оливками.',
      ingredients: [
        'Помідори - 3 шт',
        'Огірки - 2 шт',
        'Фета - 200 г',
        'Оливки чорні - 100 г',
        'Цибуля червона - 1 шт',
        'Болгарський перець - 1 шт',
        'Оливкова олія - 4 ст.л.',
        'Лимонний сік - 2 ст.л.',
        'Орегано, сіль, перець',
      ],
      steps: [
        'Наріжте всі овочі великими шматками',
        'Додайте кубики фети та оливки',
        'Приготуйте заправку з олії, лимонного соку та спецій',
        'Полийте салат заправкою',
        'Обережно перемішайте і подавайте',
      ],
    ),
    Recipe(
      id: '8',
      name: 'Чізкейк',
      category: 'Десерти',
      time: '90 хв + охолодження',
      calories: 520,
      rating: 4.9,
      emoji: '🍰',
      difficulty: 'Складна',
      servings: 12,
      description:
          'Ніжний чізкейк на основі з печива з кремовою сирною начинкою.',
      ingredients: [
        'Крем-сир - 800 г',
        'Цукор - 200 г',
        'Яйця - 4 шт',
        'Вершки 33% - 200 мл',
        'Печиво для основи - 300 г',
        'Масло вершкове - 150 г',
        'Ванільний цукор - 10 г',
        'Лимонна цедра',
      ],
      steps: [
        'Подрібніть печиво і змішайте з розтопленим маслом',
        'Сформуйте основу і поставте в холодильник',
        'Збийте крем-сир з цукром',
        'Додайте яйця по одному, потім вершки',
        'Вилийте крем на основу',
        'Випікайте при 160°C 60-70 хвилин',
        'Охолоджуйте поступово, щоб уникнути тріщин',
        'Тримайте в холодильнику мінімум 4 години',
      ],
    ),
    Recipe(
      id: '9',
      name: 'Каша вівсяна з фруктами',
      category: 'Сніданки',
      time: '10 хв',
      calories: 220,
      rating: 4.4,
      emoji: '🥣',
      difficulty: 'Легка',
      servings: 2,
      description: 'Корисний сніданок з вівсянки, свіжих фруктів та горіхів.',
      ingredients: [
        'Вівсяні пластівці - 100 г',
        'Молоко або вода - 400 мл',
        'Банан - 1 шт',
        'Ягоди (на вибір) - 100 г',
        'Мед - 2 ст.л.',
        'Горіхи - 30 г',
        'Кориця - щіпка',
      ],
      steps: [
        'Відваріть вівсянку на молоці або воді',
        'Наріжте банан кільцями',
        'Помийте ягоди',
        'Викладіть кашу в тарілки',
        'Прикрасьте фруктами, ягодами та горіхами',
        'Полийте медом і посипте корицею',
      ],
    ),
    Recipe(
      id: '10',
      name: 'Котлети по-київськи',
      category: 'Основні страви',
      time: '45 хв',
      calories: 380,
      rating: 4.7,
      emoji: '🍗',
      difficulty: 'Складна',
      servings: 4,
      description:
          'Класична страва української кухні з курячого філе з вершковим маслом всередині.',
      ingredients: [
        'Куряче філе - 4 шт',
        'Масло вершкове холодне - 100 г',
        'Зелень (кріп, петрушка)',
        'Яйця - 3 шт',
        'Борошно - 100 г',
        'Панірувальні сухарі - 150 г',
        'Сіль, перець',
        'Олія для фритюру',
      ],
      steps: [
        'Відбийте філе до товщини 5 мм',
        'Приготуйте масло з зеленню, заморозьте',
        'Загорніть масло у філе, сформуйте котлети',
        'Запанеруйте: борошно, яйце, сухарі (двічі)',
        'Обсмажте у фритюрі до золотистої скоринки',
        'Допічіть у духовці при 180°C 10-15 хвилин',
        'Подавайте гарячими з картоплею',
      ],
    ),
  ];

  final RecipeStorageService _storageService;
  final Duration _refreshDelay;
  final Duration _sortDelay;
  final List<Recipe> _userRecipes = [];
  final Set<String> _favoriteRecipeIds = <String>{};
  bool _isInitialized = false;

  // Зберігаємо відфільтровані дані
  List<Recipe> _filteredRecipes = [];
  String _currentSearchQuery = '';
  String _currentCategory = 'Всі';

  List<Recipe> get _allRecipes => [..._baseRecipes, ..._userRecipes];

  Future<void> _ensureInitialized() async {
    if (_isInitialized) return;

    _userRecipes
      ..clear()
      ..addAll(await _storageService.loadUserRecipes());

    _favoriteRecipeIds
      ..clear()
      ..addAll(await _storageService.loadFavoriteRecipeIds());

    _isInitialized = true;
  }

  RecipesDataState _buildDataState() {
    final userIds = _userRecipes.map((recipe) => recipe.id).toSet();

    return RecipesDataState(
      data: List.unmodifiable(_filteredRecipes),
      allRecipes: List.unmodifiable(_allRecipes),
      favoriteRecipeIds: Set.unmodifiable(Set<String>.from(_favoriteRecipeIds)),
      userRecipeIds: Set.unmodifiable(Set<String>.from(userIds)),
      selectedCategory: _currentCategory,
    );
  }

  // Метод завантаження рецептів
  Future<void> _onRefreshRecipesEvent(
    RefreshRecipesEvent event,
    Emitter<RecipesState> emit,
  ) async {
    emit(
      RecipesLoadingState(
        data: state.data,
        allRecipes: state.allRecipes,
        favoriteRecipeIds: state.favoriteRecipeIds,
        userRecipeIds: state.userRecipeIds,
        selectedCategory: _currentCategory,
      ),
    );

    try {
      await _ensureInitialized();

      // Симулюємо затримку завантаження
      await Future.delayed(_refreshDelay);

      // Для тесту помилки розкоментуйте наступний рядок:
      // throw Exception('Тестова помилка завантаження');

      _applyFilters();

      emit(_buildDataState());
    } catch (e) {
      emit(RecipesErrorState(
        error: 'Не вдалося завантажити рецепти: ${e.toString()}',
        data: state.data,
        allRecipes: state.allRecipes,
        favoriteRecipeIds: state.favoriteRecipeIds,
        userRecipeIds: state.userRecipeIds,
        selectedCategory: _currentCategory,
      ));
    }
  }

  // Метод пошуку рецептів
  Future<void> _onSearchRecipesEvent(
    SearchRecipesEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();
    _currentSearchQuery = event.query.toLowerCase();
    _applyFilters();
    emit(_buildDataState());
  }

  // Метод фільтрації за категорією
  Future<void> _onFilterByCategoryEvent(
    FilterByCategoryEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();
    _currentCategory = event.category;
    _applyFilters();
    emit(_buildDataState());
  }

  // Метод сортування
  Future<void> _onSortRecipesEvent(
    SortRecipesEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();

    emit(
      RecipesLoadingState(
        data: state.data,
        allRecipes: state.allRecipes,
        favoriteRecipeIds: state.favoriteRecipeIds,
        userRecipeIds: state.userRecipeIds,
        selectedCategory: _currentCategory,
      ),
    );

    await Future.delayed(_sortDelay);

    switch (event.sortType) {
      case RecipeSortType.nameAsc:
        _filteredRecipes.sort((a, b) => a.name.compareTo(b.name));
        break;
      case RecipeSortType.nameDesc:
        _filteredRecipes.sort((a, b) => b.name.compareTo(a.name));
        break;
      case RecipeSortType.ratingDesc:
        _filteredRecipes.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case RecipeSortType.caloriesAsc:
        _filteredRecipes.sort((a, b) => a.calories.compareTo(b.calories));
        break;
      case RecipeSortType.timeAsc:
        _filteredRecipes.sort((a, b) {
          int timeA = _parseTime(a.time);
          int timeB = _parseTime(b.time);
          return timeA.compareTo(timeB);
        });
        break;
    }

    emit(_buildDataState());
  }

  Future<void> _onAddRecipeEvent(
    AddRecipeEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();

    _userRecipes.insert(0, event.recipe);
    await _storageService.saveUserRecipes(_userRecipes);

    _applyFilters();
    emit(_buildDataState());
  }

  Future<void> _onUpdateRecipeEvent(
    UpdateRecipeEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();

    final index =
        _userRecipes.indexWhere((recipe) => recipe.id == event.recipe.id);
    if (index == -1) {
      return;
    }

    _userRecipes[index] = event.recipe;
    await _storageService.saveUserRecipes(_userRecipes);

    _applyFilters();
    emit(_buildDataState());
  }

  Future<void> _onDeleteRecipeEvent(
    DeleteRecipeEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();

    _userRecipes.removeWhere((recipe) => recipe.id == event.recipeId);
    _favoriteRecipeIds.remove(event.recipeId);

    await _storageService.saveUserRecipes(_userRecipes);
    await _storageService.saveFavoriteRecipeIds(_favoriteRecipeIds);

    _applyFilters();
    emit(_buildDataState());
  }

  Future<void> _onToggleFavoriteEvent(
    ToggleFavoriteEvent event,
    Emitter<RecipesState> emit,
  ) async {
    await _ensureInitialized();

    if (_favoriteRecipeIds.contains(event.recipeId)) {
      _favoriteRecipeIds.remove(event.recipeId);
    } else {
      _favoriteRecipeIds.add(event.recipeId);
    }

    await _storageService.saveFavoriteRecipeIds(_favoriteRecipeIds);
    emit(_buildDataState());
  }

  // Допоміжний метод для застосування фільтрів
  void _applyFilters() {
    _filteredRecipes = List.from(_allRecipes);

    // Фільтр за категорією
    if (_currentCategory != 'Всі') {
      _filteredRecipes = _filteredRecipes
          .where((recipe) => recipe.category == _currentCategory)
          .toList();
    }

    // Фільтр за пошуковим запитом
    if (_currentSearchQuery.isNotEmpty) {
      _filteredRecipes = _filteredRecipes.where((recipe) {
        return recipe.name.toLowerCase().contains(_currentSearchQuery) ||
            recipe.category.toLowerCase().contains(_currentSearchQuery) ||
            recipe.ingredients.any((ingredient) =>
                ingredient.toLowerCase().contains(_currentSearchQuery));
      }).toList();
    }
  }

  // Допоміжний метод для парсингу часу
  int _parseTime(String time) {
    final match = RegExp(r'(\d+)').firstMatch(time);
    if (match != null) {
      return int.parse(match.group(1)!);
    }
    return 0;
  }
}
