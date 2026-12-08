import 'package:uuid/uuid.dart';

class ClientModel {
  final String id;
  final String name;
  final String email;
  final String phone;

  ClientModel({
    String? id,
    required this.name,
    required this.email,
    required this.phone,
  }) : id = id ?? const Uuid().v4();

  ClientModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
  }) {
    return ClientModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

}

ClientModel clientFromMap(Map<String, Object?> map) {
  return ClientModel(
    id: map['id'] as String,
    name: map['name'] as String,
    email: map['email'] as String,
    phone: map['phone'] as String,
  );
}

Map<String, Object?> clientToMap(ClientModel client) {
  return {
    'id': client.id,
    'name': client.name,
    'email': client.email,
    'phone': client.phone,
  };
}
