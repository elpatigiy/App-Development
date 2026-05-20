import 'package:flutter/material.dart';

class Shipment {
  final String id;
  final String status;
  final double progress;
  final String subtext;
  
  Shipment(this.id, this.status, this.progress, this.subtext);
}

class LogisticsProvider extends ChangeNotifier {
  final List<Shipment> shipments = [
    Shipment('Tracking: TX-8392-A', 'In Transit', 0.6, 'ETA: 14:30 Today'),
    Shipment('Tracking: TX-9001-B', 'Loading', 0.1, 'ETA: 09:00 Tomorrow'),
    Shipment('Tracking: TX-8722-C', 'Delivered', 1.0, 'Delivered: 10:15 Today'),
  ];
}
