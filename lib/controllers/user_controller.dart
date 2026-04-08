import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class UserController extends ChangeNotifier {
  UserModel _user = const UserModel(
    id: '1', name: 'Sophia Patel', email: 'sophiapatel@gmail.com',
    deliveryAddress: '123 Main St Apartment 4A, New York, NY', avatarUrl: '',
  );

  UserModel get user => _user;

  void updateUser({String? name, String? email, String? deliveryAddress}) {
    _user = _user.copyWith(name: name, email: email, deliveryAddress: deliveryAddress);
    notifyListeners();
  }

  void logOut() { notifyListeners(); }
}