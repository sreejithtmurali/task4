import '../../domain/entities/users_response.dart';
import 'user_model.dart';

class UsersResponseModel extends UsersResponse {
  const UsersResponseModel({
    required super.page,
    required super.perPage,
    required super.total,
    required super.totalPages,
    required super.data,
  });

  factory UsersResponseModel.fromJson(Map<String, dynamic> json) {
    return UsersResponseModel(
      page: json['page'] ?? 1,
      perPage: json['per_page'] ?? 6,
      total: json['total'] ?? 0,
      totalPages: json['total_pages'] ?? 1,
      data: (json['data'] as List<dynamic>? ?? [])
          .map((userJson) => UserModel.fromJson(userJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'per_page': perPage,
      'total': total,
      'total_pages': totalPages,
      'data': data.map((user) => (user as UserModel).toJson()).toList(),
    };
  }
}
