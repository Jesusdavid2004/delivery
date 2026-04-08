class UserModel {
  final String id, name, email, deliveryAddress, avatarUrl;

  const UserModel({
    required this.id, required this.name, required this.email,
    required this.deliveryAddress, required this.avatarUrl,
  });

  UserModel copyWith({String? name, String? email, String? deliveryAddress}) =>
      UserModel(id: id, name: name ?? this.name, email: email ?? this.email,
        deliveryAddress: deliveryAddress ?? this.deliveryAddress, avatarUrl: avatarUrl);
}