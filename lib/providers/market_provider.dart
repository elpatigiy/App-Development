import 'package:flutter/material.dart';

class MarketPrice {
  final String crop;
  final String trendText;
  final String priceText;
  final bool isUp;

  MarketPrice(this.crop, this.trendText, this.priceText, this.isUp);
}

class MarketProvider extends ChangeNotifier {
  final double globalYieldIndex = 142.8;
  final String yieldTrendText = '+4.2%';
  final bool isYieldUp = true;
  
  final List<MarketPrice> prices = [
    MarketPrice('Maize', '+2.4%', '₦240/MT', true),
    MarketPrice('Cocoa', '-1.2%', '₦3,200/MT', false),
    MarketPrice('Soybeans', '+0.8%', '₦520/MT', true),
  ];
}
