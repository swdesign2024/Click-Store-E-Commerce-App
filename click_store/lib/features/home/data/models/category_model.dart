import 'ad_model.dart';

/// نموذج القسم (Category)
class CategoryModel {
  final int id;
  final String code;
  final String name;
  final String slug;
  final String type;
  final String companysId;
  final String departmentsId;
  final int isPublic;
  final int isActive;
  final int isPublished;
  final String mainSub;
  final String parentId;
  final int level;
  final int sortOrder;
  final ImageModel? image;

  const CategoryModel({
    required this.id,
    required this.code,
    required this.name,
    required this.slug,
    required this.type,
    required this.companysId,
    required this.departmentsId,
    required this.isPublic,
    required this.isActive,
    required this.isPublished,
    required this.mainSub,
    required this.parentId,
    required this.level,
    required this.sortOrder,
    this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int? ?? 0,
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      type: _parseString(json['type']),
      companysId: _parseString(json['companys_id']),
      departmentsId: _parseString(json['departments_id']),
      isPublic: _parseInt(json['is_public']),
      isActive: _parseInt(json['is_active']),
      isPublished: _parseInt(json['is_published']),
      mainSub: json['main_sub'] as String? ?? '',
      parentId: _parseString(json['parent_id']),
      level: _parseInt(json['level']),
      sortOrder: _parseInt(json['sort_order']),
      image: json['image'] != null && json['image'] is Map<String, dynamic>
          ? ImageModel.fromJson(json['image'] as Map<String, dynamic>)
          : null,
    );
  }

  /// هل هذا قسم رئيسي نشط؟
  bool get isMainActive => mainSub == 'main' && isActive == 1;

  /// هل هذا قسم رئيسي (ليس له أب)؟
  bool get isRootCategory => parentId.isEmpty;

  /// رابط الصورة المصغرة
  String? get thumbnailUrl => image?.thumb ?? image?.bestUrl;

  /// تحويل القيم المختلطة إلى String بأمان
  static String _parseString(dynamic value) {
    if (value == null) return '';
    return value.toString();
  }

  /// تحويل القيم المختلطة إلى int بأمان
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
