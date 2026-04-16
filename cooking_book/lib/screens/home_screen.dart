import 'package:flutter/material.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import '../repositories/auth_repository.dart';
import '../constants/app_strings.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'add_recipe_screen.dart';
import 'favorites_screen.dart';
import 'recipes_list_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _analytics = FirebaseAnalytics.instance;
  final _authRepository = AuthRepository();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _analytics.logScreenView(screenName: 'HomeScreen');
  }

  Future<void> _handleLogout() async {
    final t = AppStrings.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.logoutTitle),
        content: Text(t.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(t.exit),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _authRepository.signOut();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.logoutSuccess),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    }
  }

  String _getUserInitials() {
    final user = _authRepository.currentUser;
    if (user?.displayName != null && user!.displayName!.isNotEmpty) {
      final parts = user.displayName!.split(' ');
      if (parts.length >= 2) {
        return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      }
      return parts[0][0].toUpperCase();
    }
    return user?.email?[0].toUpperCase() ?? 'U';
  }

  List<Widget> _screens(AppStrings t) {
    return [
      const RecipesListScreen(),
      const SearchScreen(),
      const AddRecipeScreen(),
      const FavoritesScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appTitle),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          Semantics(
            button: true,
            label: t.profileAvatarA11y,
            child: GestureDetector(
              onTap: _handleLogout,
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: CircleAvatar(
                  backgroundColor: colorScheme.surface,
                  child: Text(
                    _getUserInitials(),
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _screens(t)[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          _analytics.logEvent(
            name: 'tab_change',
            parameters: {'tab_index': index},
          );
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: Colors.grey.shade400,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: t.homeNav,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.search),
            label: t.searchNav,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.add_circle, size: 32),
            label: t.addNav,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite),
            label: t.favoritesNav,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: t.profileNav,
          ),
        ],
      ),
    );
  }
}
