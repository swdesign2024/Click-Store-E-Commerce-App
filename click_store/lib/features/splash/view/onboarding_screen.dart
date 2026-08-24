import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/splash_provider.dart';
import '../../main/view/main_screen.dart';

/// شاشات التعريف بالتطبيق (Onboarding)
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      imageAsset: 'assets/images/logo.png',
      icon: Icons.storefront_rounded,
      title: 'مرحباً بك في كليك ستور',
      subtitle: 'وجهتك الأولى لتسوق كل ما تحتاجه\nبأفضل الأسعار وأكثرها تنافسية',
      color: AppColors.secondary,
    ),
    _OnboardingPage(
      icon: Icons.rocket_launch_rounded,
      title: 'سرعة، جودة، وأمان',
      subtitle: 'نضمن لك تجربة تسوق سلسة\nوحماية تامة لبياناتك ومشترياتك',
      color: AppColors.accent,
    ),
  ];

  void _goToNextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    ref.read(splashProvider.notifier).markSplashSeen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const MainScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.background,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // زر التخطي
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton(
                    onPressed: _finishOnboarding,
                    child: Text(
                      'تخطي',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),

              // محتوى الصفحات
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return _buildPage(page);
                  },
                ),
              ),

              // المؤشرات (Dots)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 28 : 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? AppColors.secondary
                            : AppColors.greyLight,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),

              // زر التالي / ابدأ الآن
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FloatingActionButton(
                    onPressed: _finishOnboarding,
                    backgroundColor: AppColors.secondary,
                    shape: const CircleBorder(),
                    elevation: 4,
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // أيقونة / شعار
          page.imageAsset != null
              ? Image.asset(
                  page.imageAsset!,
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                )
              : Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: page.color.withAlpha(38),
                    border: Border.all(
                      color: page.color.withAlpha(77),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    page.icon,
                    size: 80,
                    color: page.color,
                  ),
                ),
          const SizedBox(height: 48),

          // العنوان
          Text(
            page.title,
            style: AppTextStyles.headingLarge.copyWith(
              color: AppColors.primary,
              fontSize: 26,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // الوصف
          Text(
            page.subtitle,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
              height: 1.8,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// نموذج بيانات صفحة Onboarding
class _OnboardingPage {
  final IconData icon;
  final String? imageAsset;
  final String title;
  final String subtitle;
  final Color color;

  const _OnboardingPage({
    required this.icon,
    this.imageAsset,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}
