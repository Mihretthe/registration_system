import 'package:registration_system/features/authentucation/domain/entities/user.dart';

class UserModel extends User {

  final String name;
  final String email;
  final String role;

  UserModel({required this.name, required this.email, required this.role}):super(email: email, name: name, role: role);

  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(name: json['name'], email: json['email'], role: json['role']);
  }

  Map<String, dynamic> toJson(){
    return {
      'name': name,
      'email': email,
      'role': role
    };
  }

}