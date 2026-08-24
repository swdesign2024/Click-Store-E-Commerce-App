/// نموذج الصورة العام
class ImageModel {
  final String? original;
  final String? small;
  final String? medium;
  final String? large;
  final String? thumb;

  const ImageModel({
    this.original,
    this.small,
    this.medium,
    this.large,
    this.thumb,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      original: _fixUrl(json['original'] as String?),
      small: _fixUrl(json['small'] as String?),
      medium: _fixUrl(json['medium'] as String?),
      large: _fixUrl(json['large'] as String?),
      thumb: _fixUrl(json['thumb'] as String?),
    );
  }

  /// تصحيح روابط الصور وتغيير الدومين إذا كان خاطئاً (localhost)
  static String? _fixUrl(String? url) {
    if (url == null || url.isEmpty) return null;

    // استبدال localhost فقط بالدومين المقترح من المستخدم
    if (url.contains('localhost:8006')) {
      return url.replaceFirst('http://localhost:8006', 'https://account.now-ye.com');
    }

    return url;
  }

  /// الحصول على أفضل رابط متاح للصورة
  String? get bestUrl => medium ?? large ?? original ?? thumb ?? small;
}

/// نموذج الإعلان
class AdModel {
  final int id;
  final String slug;
  final String name;
  final String description;
  final String type;
  final String typeProcess;
  final String title;
  final String subTitle;
  final String link;
  final String shortDescription;
  final int isActive;
  final ImageModel? image;

  const AdModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.type,
    required this.typeProcess,
    required this.title,
    required this.subTitle,
    required this.link,
    required this.shortDescription,
    this.isActive = 1,
    this.image,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json['id'] as int? ?? 0,
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      type: json['type'] as String? ?? '',
      typeProcess: json['type_process'] as String? ?? '',
      title: json['title'] as String? ?? '',
      subTitle: json['sub_title'] as String? ?? '',
      link: json['link'] as String? ?? '',
      shortDescription: json['short_description'] as String? ?? '',
      isActive: json['is_active'] as int? ?? 1,
      image: json['image'] != null
          ? ImageModel.fromJson(json['image'] as Map<String, dynamic>)
          : null,
    );
  }

  /// هل هذا الإعلان قابل للعرض كـ Slide؟
  bool get isValidSlide => type == 'slide' && typeProcess == 'image';

  /// هل يوجد رابط للفتح عند الضغط؟
  bool get hasLink => link.isNotEmpty;

  /// رابط الصورة للعرض (medium)
  String? get displayImageUrl => image?.medium ?? image?.bestUrl;
}
