import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/image_placeholder.dart';
import '../data/models/ad_model.dart';
import '../view/ad_details_screen.dart';

/// Carousel Slider للإعلانات
class AdsSlider extends StatefulWidget {
  final List<AdModel> ads;

  const AdsSlider({super.key, required this.ads});

  @override
  State<AdsSlider> createState() => _AdsSliderState();
}

class _AdsSliderState extends State<AdsSlider> {
  int _currentIndex = 0;

  void _openAdDetails(AdModel ad) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AdDetailsScreen(ad: ad),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.ads.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        // السلايدر
        FlutterCarousel(
          items: widget.ads.map((ad) => _buildAdCard(ad)).toList(),
          options: CarouselOptions(
            height: 180,
            viewportFraction: 0.92,
            enlargeCenterPage: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.easeInOutCubic,
            showIndicator: false,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ),
        ),
        const SizedBox(height: 12),

        // مؤشرات النقاط
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.ads.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentIndex == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentIndex == index
                    ? AppColors.secondary
                    : AppColors.greyLight,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdCard(AdModel ad) {
    return GestureDetector(
      onTap: () => _openAdDetails(ad),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withAlpha(38),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // الصورة
            Positioned.fill(
              child: Hero(
                tag: 'ad_${ad.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ad.displayImageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: ad.displayImageUrl!,
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.greyBackground,
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              const ImagePlaceholder(
                            height: 180,
                            icon: Icons.campaign_rounded,
                            borderRadius: BorderRadius.zero,
                          ),
                        )
                      : const ImagePlaceholder(
                          height: 180,
                          icon: Icons.campaign_rounded,
                          borderRadius: BorderRadius.zero,
                        ),
                ),
              ),
            ),

            // النص (اختياري - يظهر إذا كان الاسم أو العنوان متاحاً)
            if (ad.name.isNotEmpty || ad.title.isNotEmpty)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(16),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withAlpha(153),
                      ],
                    ),
                  ),
                  child: Text(
                    ad.title.isNotEmpty ? ad.title : ad.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
