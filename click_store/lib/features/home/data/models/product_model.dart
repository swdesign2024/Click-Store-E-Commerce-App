import 'ad_model.dart';

/// نموذج المنتج
class ProductModel {
  final int id;
  final String name;
  final double price;
  final ImageModel? image;
  final List<PriceUnit> pricesUnits;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.image,
    required this.pricesUnits,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // تحليل prices_units
    List<PriceUnit> units = [];
    final pricesUnitsData = json['prices_units'];
    if (pricesUnitsData != null && pricesUnitsData is Map<String, dynamic>) {
      final data = pricesUnitsData['data'];
      if (data != null && data is List) {
        units = data
            .map((e) => PriceUnit.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    }

    return ProductModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      price: _parseDouble(json['price']),
      image: json['image'] != null && json['image'] is Map<String, dynamic>
          ? ImageModel.fromJson(json['image'] as Map<String, dynamic>)
          : null,
      pricesUnits: units,
    );
  }

  /// هل يوجد أكثر من وحدة سعر؟
  bool get hasMultipleUnits => pricesUnits.length > 1;

  /// السعر الافتراضي للعرض
  double get displayPrice =>
      pricesUnits.isNotEmpty ? pricesUnits.first.price : price;

  /// اسم الوحدة الافتراضية
  String get displayUnit =>
      pricesUnits.isNotEmpty ? pricesUnits.first.unitsName : '';

  /// رابط صورة المنتج (thumb)
  String? get thumbnailUrl => image?.thumb ?? image?.bestUrl;

  /// تنسيق السعر للعرض
  String get formattedPrice => _formatPrice(displayPrice);

  /// تنسيق رقم السعر
  static String _formatPrice(double price) {
    if (price == price.roundToDouble()) {
      return price.toInt().toString();
    }
    return price.toStringAsFixed(2);
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}

/// نموذج وحدة السعر
class PriceUnit {
  final String unitsName;
  final double price;

  const PriceUnit({
    required this.unitsName,
    required this.price,
  });

  factory PriceUnit.fromJson(Map<String, dynamic> json) {
    return PriceUnit(
      unitsName: json['units_name'] as String? ?? '',
      price: ProductModel._parseDouble(json['price']),
    );
  }

  /// تنسيق السعر للعرض
  String get formattedPrice => ProductModel._formatPrice(price);
}

/// نموذج معلومات الترقيم (Pagination)
class PaginationModel {
  final int total;
  final int count;
  final int perPage;
  final int currentPage;
  final int totalPages;

  const PaginationModel({
    required this.total,
    required this.count,
    required this.perPage,
    required this.currentPage,
    required this.totalPages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      total: json['total'] as int? ?? 0,
      count: json['count'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
      currentPage: json['current_page'] as int? ?? 1,
      totalPages: json['total_pages'] as int? ?? 1,
    );
  }

  /// هل يوجد صفحة تالية؟
  bool get hasNextPage => currentPage < totalPages;
}

/// نتيجة طلب المنتجات مع الـ Pagination
class ProductsResponse {
  final List<ProductModel> products;
  final PaginationModel pagination;

  const ProductsResponse({
    required this.products,
    required this.pagination,
  });
}
