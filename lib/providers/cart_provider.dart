import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/commodity.dart';

class CartItem {
  final Commodity commodity;
  int quantity;

  CartItem({required this.commodity, this.quantity = 1});

  Map<String, dynamic> toJson() {
    return {
      'commodity': commodity.toJson(),
      'quantity': quantity,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      commodity: Commodity.fromJson(json['commodity']),
      quantity: json['quantity'],
    );
  }
}

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = true;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  CartProvider() {
    _loadCart();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartData = prefs.getString('cart_items');
    if (cartData != null) {
      final List<dynamic> decoded = jsonDecode(cartData);
      _items = decoded.map((item) => CartItem.fromJson(item)).toList();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_items.map((item) => item.toJson()).toList());
    await prefs.setString('cart_items', encoded);
  }

  void addToCart(Commodity commodity) {
    final index = _items.indexWhere((item) => item.commodity.id == commodity.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(commodity: commodity));
    }
    _saveCart();
    notifyListeners();
  }

  void removeFromCart(String id) {
    _items.removeWhere((item) => item.commodity.id == id);
    _saveCart();
    notifyListeners();
  }

  void updateQuantity(String id, int quantity) {
    final index = _items.indexWhere((item) => item.commodity.id == id);
    if (index >= 0) {
      if (quantity <= 0) {
        removeFromCart(id);
      } else {
        _items[index].quantity = quantity;
        _saveCart();
        notifyListeners();
      }
    }
  }

  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + (item.commodity.price * item.quantity));
  }

  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }
}
