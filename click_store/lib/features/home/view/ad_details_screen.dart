import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/image_placeholder.dart';
import '../data/models/ad_model.dart';

class AdDetailsScreen extends StatelessWidget {
  final AdModel ad;

  const AdDetailsScreen({super.key, required this.ad});

  Future<void> _openLink() async {
    final uri = Uri.tryParse(ad.link);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('تفاصيل الإعلان', style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Header
            Hero(
              tag: 'ad_${ad.id}',
              child: ad.displayImageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: ad.displayImageUrl!,
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: AppColors.greyBackground,
                        height: 250,
                        child: const Center(
                          child: CircularProgressIndicator(color: AppColors.secondary),
                        ),
                      ),
                      errorWidget: (context, url, error) => const ImagePlaceholder(
                        height: 250,
                        icon: Icons.campaign_rounded,
                        borderRadius: BorderRadius.zero,
                      ),
                    )
                  : const ImagePlaceholder(
                      height: 250,
                      icon: Icons.campaign_rounded,
                      borderRadius: BorderRadius.zero,
                    ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  if (ad.title.isNotEmpty || ad.name.isNotEmpty)
                    Text(
                      ad.title.isNotEmpty ? ad.title : ad.name,
                      style: AppTextStyles.headingMedium.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  
                  if (ad.subTitle.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      ad.subTitle,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],

                  // Short Description
                  if (ad.shortDescription.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      ad.shortDescription,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textPrimary.withAlpha(200),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),
                  
                  // Metadata Badges
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildBadge(ad.type, AppColors.primary),
                      _buildBadge(ad.typeProcess, AppColors.accent),
                    ],
                  ),

                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Description
                  if (ad.description.isNotEmpty) ...[
                    Text(
                      'التفاصيل الكاملة',
                      style: AppTextStyles.headingSmall.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ad.description,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.6,
                      ),
                    ),
                  ],

                  // Action Button
                  if (ad.hasLink) ...[
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: _openLink,
                        icon: const Icon(Icons.open_in_new_rounded, color: AppColors.white),
                        label: Text(
                          'تصفح العرض',
                          style: AppTextStyles.buttonLarge.copyWith(color: AppColors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 2,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(77)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
