import 'package:flutter/material.dart';
import 'package:povplus1/core/theme/app_theme.dart';
import 'home_page.dart';
import 'explore_page.dart';
import 'add_quote_page.dart';

class MainPage extends StatefulWidget {
  final String? selectedMood;
  
  const MainPage({super.key, this.selectedMood});

  @override
  State<MainPage> createState() => _MainPageState();
}

// Classe helper pour la navigation avec mood
class MainPageWithMood extends StatelessWidget {
  final String selectedMood;
  
  const MainPageWithMood({super.key, required this.selectedMood});
  
  @override
  Widget build(BuildContext context) {
    return MainPage(selectedMood: selectedMood);
  }
}

class _MainPageState extends State<MainPage> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    // Si un mood est sélectionné, commencer sur HomePage (index 0)
    _currentIndex = widget.selectedMood != null ? 0 : 0;
  }

  List<Widget> get _pages => [
    HomePage(selectedMood: widget.selectedMood),
    const ExplorePage(),
    const AddQuotePage(),
  ];

  final List<String> _titles = ['Accueil', 'Explorer', 'Ajouter'];

  final List<IconData> _icons = [
    Icons.home,
    Icons.explore,
    Icons.add_circle_outline,
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isDark ? AppTheme.cardColor : AppTheme.backgroundColor,
        selectedItemColor: isDark ? Colors.white : Colors.black,
        unselectedItemColor: isDark ? Colors.grey[400] : Colors.grey[600],
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(_icons[0]), label: _titles[0]),
          BottomNavigationBarItem(icon: Icon(_icons[1]), label: _titles[1]),
          BottomNavigationBarItem(icon: Icon(_icons[2]), label: _titles[2]),
        ],
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
        selectedIconTheme: const IconThemeData(size: 28),
        unselectedIconTheme: const IconThemeData(size: 24),
      ),
    );
  }
}
