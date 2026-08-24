/// نموذج بيانات المستخدم
class UserModel {
  final int id;
  final String name;
  final String? email;
  final String? mobile;
  final String? avatar;
  final String? address;

  const UserModel({
    required this.id,
    required this.name,
    this.email,
    this.mobile,
    this.avatar,
    this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      avatar: json['avatar'] as String?,
      address: json['address'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'avatar': avatar,
      'address': address,
    };
  }
}
