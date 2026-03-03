import '../../domain/entities/user_entity.dart';

class UserModel extends User {
  const UserModel({
    required super.name,
    required super.email,
    super.mobile,
    super.gender,
    super.photo,
    required super.roleId,
    required super.status,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'],
      gender: json['gender'],
      photo: json['photo'],
      roleId: json['role_id'] ?? 0,
      status: json['status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'mobile': mobile,
      'gender': gender,
      'photo': photo,
      'role_id': roleId,
      'status': status,
    };
  }
}

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.token,
    required super.userId,
    required super.user,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return AuthUserModel(
      token: data['token'] ?? '',
      userId: data['user_id'] ?? 0,
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
    );
  }
}
