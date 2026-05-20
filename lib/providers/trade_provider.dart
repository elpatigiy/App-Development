import 'package:flutter/material.dart';

class Trade {
  final String title;
  final String volume;
  final String value;
  
  Trade(this.title, this.volume, this.value);
}

class MarketListing {
  final String title;
  final String origin;
  final String price;
  final String available;
  
  MarketListing(this.title, this.origin, this.price, this.available);
}

class TradeProvider extends ChangeNotifier {
  final List<Trade> recentTrades = [
    Trade('Maize • Grade A', '500 MT', '₦120,000'),
    Trade('Cocoa Beans', '100 MT', '₦320,000'),
    Trade('Soybeans', '250 MT', '₦130,000'),
  ];
  
  final List<MarketListing> activeListings = [
    MarketListing('Premium Wheat - Grade 1', 'North Region Farm', '₦300/MT', '1,200 MT'),
    MarketListing('Organic Soybean', 'Valley Agrics', '₦550/MT', '800 MT'),
    MarketListing('Export Quality Cocoa', 'Western Estates', '₦3,400/MT', '200 MT'),
  ];
}
