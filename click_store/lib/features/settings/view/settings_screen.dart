import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/providers/auth_state.dart';
import '../../auth/presentation/screens/login_screen.dart';
import '../../auth/presentation/screens/register_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final isLoggedIn = authState.isLoggedIn;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('الإعدادات', style: TextStyle(color: AppColors.white)),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // معلومات المستخدم
          if (isLoggedIn && authState.user != null)
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withAlpha(13),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.secondary.withAlpha(30),
                    child: const Icon(Icons.person, color: AppColors.secondary, size: 30),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authState.user!.name,
                          style: AppTextStyles.headingSmall.copyWith(fontSize: 16),
                        ),
                        if (authState.user!.email != null)
                          Text(
                            authState.user!.email!,
                            style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          // إعدادات عامة
          _buildSettingsGroup(
            title: 'إعدادات عامة',
            items: [
              _buildSettingsItem(
                icon: Icons.language_rounded,
                title: 'تغيير اللغة',
                subtitle: 'العربية',
                onTap: () {},
              ),
              _buildSettingsItem(
                icon: Icons.public_rounded,
                title: 'إعدادات المنطقة',
                subtitle: 'إعدادات الشحن والدولة',
                onTap: () {},
              ),
              _buildSettingsItem(
                icon: Icons.storefront_rounded,
                title: 'خيارات المتجر',
                subtitle: 'العملة والتواصل',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 24),

          // معلومات التطبيق
          _buildSettingsGroup(
            title: 'معلومات التطبيق',
            items: [
              _buildSettingsItem(
                icon: Icons.info_outline_rounded,
                title: 'عن التطبيق',
                subtitle: 'الإصدار 1.0.0',
                onTap: () {},
              ),
              _buildSettingsItem(
                icon: Icons.privacy_tip_outlined,
                title: 'سياسة الخصوصية',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 24),

          // الحساب
          _buildSettingsGroup(
            title: 'الحساب',
            items: [
              if (!isLoggedIn)
                _buildSettingsItem(
                  icon: Icons.login_rounded,
                  title: 'تسجيل الدخول',
                  subtitle: 'سجّل دخولك لإدارة حسابك',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                ),
              if (isLoggedIn) ...[
                _buildSettingsItem(
                  icon: Icons.logout_rounded,
                  title: 'تسجيل الخروج',
                  iconColor: AppColors.warning,
                  onTap: () => _showLogoutDialog(context, ref),
                ),
                _buildSettingsItem(
                  icon: Icons.delete_forever_rounded,
                  title: 'حذف الحساب',
                  iconColor: AppColors.error,
                  onTap: () => _showDeleteDialog(context, ref),
                ),
              ],
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warning,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('نعم، سجّل خروج', style: TextStyle(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الحساب'),
        content: const Text(
          'هل أنت متأكد من حذف حسابك؟\nهذا الإجراء لا يمكن التراجع عنه.',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final success = await ref.read(authProvider.notifier).deleteAccount();
              if (success && context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('نعم، احذف الحساب', style: TextStyle(color: AppColors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Text(
            title,
            style: AppTextStyles.headingSmall.copyWith(
              color: AppColors.primary,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withAlpha(13),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? AppColors.primary).withAlpha(20),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor ?? AppColors.primary),
      ),
      title: Text(title, style: AppTextStyles.bodyLarge),
      subtitle: subtitle != null
          ? Text(subtitle, style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey))
          : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.grey),
    );
  }
}
