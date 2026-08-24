import 'package:flutter/material.dart';
import '../../home/view/home_screen.dart';
import '../../categories/view/categories_screen.dart';
import '../../orders/view/orders_screen.dart';
import '../../settings/view/settings_screen.dart';
import '../../cart/view/cart_screen.dart';
import '../../../core/theme/app_colors.dart';

/// الشاشة الرئيسية الحاوية للتبويبات السفلية بتصميم عصري
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    CategoriesScreen(),
    OrdersScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 24.0),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withAlpha(77),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: FloatingActionButton(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.white,
            elevation: 0, // نعتمد على الظل الخارجي ليعطيه مظهر حديث
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100), // دائري تماماً
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
            child: const Icon(Icons.shopping_bag_rounded, size: 28),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withAlpha(20),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 10.0,
          color: AppColors.white,
          elevation: 0, // أزلنا الـ elevation لصالح الظل المخصص
          padding: EdgeInsets.zero,
          child: SizedBox(
            height: 65,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavItem(icon: Icons.home_rounded, label: 'الرئيسية', index: 0),
                      _buildNavItem(icon: Icons.dashboard_customize_rounded, label: 'الأقسام', index: 1),
                    ],
                  ),
                ),
                const SizedBox(width: 48), // مساحة وسطية للزر العائم
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavItem(icon: Icons.receipt_long_rounded, label: 'الطلبات', index: 2),
                      _buildNavItem(icon: Icons.settings_rounded, label: 'الإعدادات', index: 3),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = _currentIndex == index;
    return InkWell(
      onTap: () {
        setState(() => _currentIndex = index);
      },
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                icon,
                size: isSelected ? 26 : 24,
                color: isSelected ? AppColors.secondary : AppColors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'Cairo',
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? AppColors.secondary : AppColors.grey,
              ),
            )
          ],
        ),
      ),
    );
  }
}
