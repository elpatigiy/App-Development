import 'package:flutter/material.dart';
import 'dart:math';

class AdminUser {
  final String id;
  final String name;
  final String email;
  final String role;
  bool isVerified;
  bool isBlocked;
  final String joinedDate;

  AdminUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.isVerified = false,
    this.isBlocked = false,
    required this.joinedDate,
  });
}

class AdminListing {
  final String id;
  final String commodity;
  final String farmer;
  final double quantity;
  final double price;
  String status; // pending, approved, rejected
  final String date;

  AdminListing({
    required this.id,
    required this.commodity,
    required this.farmer,
    required this.quantity,
    required this.price,
    this.status = 'pending',
    required this.date,
  });
}

class AdminOrder {
  final String id;
  final String buyer;
  final String seller;
  final String commodity;
  final double amount;
  final String status; // completed, pending, disputed
  final String date;

  AdminOrder({
    required this.id,
    required this.buyer,
    required this.seller,
    required this.commodity,
    required this.amount,
    required this.status,
    required this.date,
  });
}

class AdminProvider extends ChangeNotifier {
  // Mock Users
  List<AdminUser> users = [
    AdminUser(id: '1', name: 'John Doe', email: 'john@farm.com', role: 'Farmer', isVerified: true, joinedDate: '2023-10-12'),
    AdminUser(id: '2', name: 'Sarah Smith', email: 'sarah@buy.com', role: 'Buyer', isVerified: true, joinedDate: '2023-11-05'),
    AdminUser(id: '3', name: 'Mike Driver', email: 'mike@logistics.com', role: 'Driver', isVerified: false, joinedDate: '2024-01-20'),
    AdminUser(id: '4', name: 'Alice Op', email: 'alice@center.com', role: 'Operator', isVerified: true, joinedDate: '2023-09-15'),
  ];

  // Mock Listings
  List<AdminListing> listings = [
    AdminListing(id: 'L1', commodity: 'Maize', farmer: 'John Doe', quantity: 500, price: 245, status: 'approved', date: '2024-05-01'),
    AdminListing(id: 'L2', commodity: 'Cocoa', farmer: 'Sani Farms', quantity: 120, price: 3120, status: 'pending', date: '2024-05-08'),
    AdminListing(id: 'L3', commodity: 'Soya Beans', farmer: 'Green Valley', quantity: 300, price: 410, status: 'pending', date: '2024-05-09'),
  ];

  // Mock Orders
  List<AdminOrder> orders = [
    AdminOrder(id: 'ORD-001', buyer: 'Sarah Smith', seller: 'John Doe', commodity: 'Maize', amount: 122500, status: 'completed', date: '2024-04-28'),
    AdminOrder(id: 'ORD-002', buyer: 'Global Exports', seller: 'Sani Farms', commodity: 'Cocoa', amount: 374400, status: 'pending', date: '2024-05-05'),
    AdminOrder(id: 'ORD-003', buyer: 'Eco Foods', seller: 'Green Valley', commodity: 'Soya Beans', amount: 123000, status: 'disputed', date: '2024-05-07'),
  ];

  // Stats
  double get totalRevenue => orders.fold(0, (sum, item) => sum + item.amount);
  int get activeUsers => users.where((u) => !u.isBlocked).length;
  int get pendingApprovals => listings.where((l) => l.status == 'pending').length;

  // Actions
  void toggleUserBlock(String id) {
    final index = users.indexWhere((u) => u.id == id);
    if (index != -1) {
      users[index].isBlocked = !users[index].isBlocked;
      notifyListeners();
    }
  }

  void verifyUser(String id) {
    final index = users.indexWhere((u) => u.id == id);
    if (index != -1) {
      users[index].isVerified = true;
      notifyListeners();
    }
  }

  void updateListingStatus(String id, String status) {
    final index = listings.indexWhere((l) => l.id == id);
    if (index != -1) {
      listings[index].status = status;
      notifyListeners();
    }
  }

  void updateOrderStatus(String id, String status) {
    final index = orders.indexWhere((o) => o.id == id);
    if (index != -1) {
      final oldOrder = orders[index];
      orders[index] = AdminOrder(
        id: oldOrder.id,
        buyer: oldOrder.buyer,
        seller: oldOrder.seller,
        commodity: oldOrder.commodity,
        amount: oldOrder.amount,
        status: status,
        date: oldOrder.date,
      );
      notifyListeners();
    }
  }

  // Analytics Data (Mock)
  List<double> get weeklyRevenue => [45000, 52000, 38000, 61000, 59000, 72000, 68000];
  List<String> get commodityTrends => ['Maize (+4%)', 'Cocoa (-1%)', 'Soya (+2%)', 'Cassava (0%)'];
}
