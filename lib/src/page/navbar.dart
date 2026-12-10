import 'package:flutter/material.dart';
import 'package:mobile_skripsi/src/page/profil.dart';
import 'package:mobile_skripsi/src/page/ai.dart';
import 'package:mobile_skripsi/src/page/makan.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => NavbarpageState();
}

class NavbarpageState extends State<Navbar> {
  int _selectedIndex = 0;
  static const Color _barColor = Color(0xFF0E88F2);
  static const Color _activePillColor = Colors.white;
  final List<Widget> pages = const [
    profil(),
    AiPage(),
    Makan(),
    _PlaceholderTab(title: 'Panduan', icon: Icons.menu_book),
    _PlaceholderTab(title: 'Pengaturan', icon: Icons.settings),
  ];

  final List<_NavItemData> _items = const [
    _NavItemData(
      activeIcon: Icons.person,
      inactiveIcon: Icons.person_outline,
      label: 'Profil',
    ),
    _NavItemData(
      activeIcon: Icons.auto_awesome,
      inactiveIcon: Icons.auto_awesome_outlined,
      label: 'AI',
    ),
    _NavItemData(
      activeIcon: Icons.restaurant,
      inactiveIcon: Icons.restaurant_outlined,
      label: 'Makanan',
    ),
    _NavItemData(
      activeIcon: Icons.menu_book,
      inactiveIcon: Icons.menu_book_outlined,
      label: 'Panduan',
    ),
    _NavItemData(
      activeIcon: Icons.settings,
      inactiveIcon: Icons.settings_outlined,
      label: 'Pengaturan',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          height: 64,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: _barColor,
            borderRadius: BorderRadius.circular(999),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final isSelected = _selectedIndex == index;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    height: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? _activePillColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected ? item.activeIcon : item.inactiveIcon,
                          size: 22,
                          color: isSelected ? _barColor : Colors.white,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isSelected ? _barColor : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  final IconData activeIcon;
  final IconData inactiveIcon;
  final String label;

  const _NavItemData({
    required this.activeIcon,
    required this.inactiveIcon,
    required this.label,
  });
}

class _PlaceholderTab extends StatelessWidget {
  final String title;
  final IconData icon;

  const _PlaceholderTab({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 8),
            Text('Halaman $title'),
          ],
        ),
      ),
    );
  }
}
