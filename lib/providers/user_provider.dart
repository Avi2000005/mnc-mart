import 'package:flutter/material.dart';

class OrderItem {
  final String id;
  final String productName;
  final double price;
  final int quantity;

  OrderItem({
    required this.id,
    required this.productName,
    required this.price,
    required this.quantity,
  });
}

class OrderModel {
  final String id;
  final String date;
  final List<OrderItem> items;
  final double totalAmount;
  final String status; // 'Pending', 'Completed'

  OrderModel({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.status,
  });
}

class UserProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _userName;
  String? _email;
  final List<OrderModel> _orders = [];

  bool get isLoggedIn => _isLoggedIn;
  String? get userName => _userName;
  String? get email => _email;
  List<OrderModel> get orders => _orders;

  void login(String email, String password) {
    _isLoggedIn = true;
    final parts = email.split('@');
    _userName = parts.isNotEmpty ? parts[0] : 'User';
    _email = email;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _userName = null;
    _email = null;
    _orders.clear(); // Clear orders on logout
    notifyListeners();
  }

  void updateProfile(String newName, String newEmail) {
    _userName = newName;
    _email = newEmail;
    notifyListeners();
  }

  void addOrder(OrderModel order) {
    _orders.insert(0, order);
    notifyListeners();
  }
}
