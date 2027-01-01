import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppUser {
  final String name;
  final String phone;
  const AppUser(this.name, this.phone);
}

class AuthNotifier extends Notifier<AppUser?> {
  @override
  AppUser? build() => null;

  void login(String name, String phone) => state = AppUser(name, phone);

  void logout() => state = null;
}

final authProvider = NotifierProvider<AuthNotifier, AppUser?>(
  AuthNotifier.new,
);
