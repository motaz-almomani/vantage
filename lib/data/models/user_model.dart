class UserModel {
  final String id;
  final String name;
  final String email;
  final List<String>? watchList;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.watchList,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      watchList: json['watchList'] != null ? List<String>.from(json['watchList']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'watchList': watchList,
    };
  }
}
