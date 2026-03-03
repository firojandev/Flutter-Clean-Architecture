import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String name;
  final String email;
  final String? mobile;
  final String? gender;
  final String? photo;
  final int roleId;
  final int status;

  const User({
    required this.name,
    required this.email,
    this.mobile,
    this.gender,
    this.photo,
    required this.roleId,
    required this.status,
  });

  @override
  List<Object?> get props => [name, email, mobile, gender, photo, roleId, status];
}

class AuthUser extends Equatable {
  final String token;
  final int userId;
  final User user;

  const AuthUser({
    required this.token,
    required this.userId,
    required this.user,
  });

  @override
  List<Object?> get props => [token, userId, user];
}
