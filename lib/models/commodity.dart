class Commodity {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final String origin;
  final String location;
  final String availability;
  final String deliveryTime;
  final String grade;
  final List<String> tags;
  final String imageUrl;
  final String description;
  final bool verified;

  Commodity({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.origin,
    required this.location,
    required this.availability,
    required this.deliveryTime,
    required this.grade,
    required this.tags,
    required this.imageUrl,
    required this.description,
    required this.verified,
  });

  factory Commodity.fromJson(Map<String, dynamic> json) {
    return Commodity(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: json['price'].toDouble(),
      unit: json['unit'],
      origin: json['origin'],
      location: json['location'],
      availability: json['availability'],
      deliveryTime: json['deliveryTime'],
      grade: json['grade'],
      tags: List<String>.from(json['tags']),
      imageUrl: json['imageUrl'],
      description: json['description'],
      verified: json['verified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      'origin': origin,
      'location': location,
      'availability': availability,
      'deliveryTime': deliveryTime,
      'grade': grade,
      'tags': tags,
      'imageUrl': imageUrl,
      'description': description,
      'verified': verified,
    };
  }
}

final List<Commodity> mockCommodities = [
  Commodity(
    id: 'cocoa-ivory-coast',
    name: 'Ivory Coast Cocoa',
    category: 'Grains',
    price: 2450.00,
    unit: 'MT',
    origin: 'Ivory Coast',
    location: 'Apapa Port',
    availability: '800 MT',
    deliveryTime: '12d',
    grade: 'GRADE AAA',
    tags: ['FERMENTED', 'CERTIFIED'],
    imageUrl: 'https://images.unsplash.com/photo-1551754655-cd27e38d2076?w=600',
    description: 'Premium fermented cocoa beans from the heart of Ivory Coast. Sun-dried and quality certified for international export.',
    verified: true,
  ),
  Commodity(
    id: 'ethiopian-coffee',
    name: 'Ethiopian Yirgacheffe',
    category: 'Grains',
    price: 4120.00,
    unit: 'MT',
    origin: 'Ethiopia',
    location: 'Abuja Hub',
    availability: '2,500 Sets',
    deliveryTime: '18d',
    grade: 'ARABICA',
    tags: ['WASHED', 'DIRECT TRADE'],
    imageUrl: 'https://images.unsplash.com/photo-1596547609652-9fc5d8e7d23a?w=600',
    description: 'Hand-picked Arabica beans with distinctive floral and citrus notes. Sourced directly from Yirgacheffe washing stations.',
    verified: true,
  ),
  Commodity(
    id: 'brazilian-corn',
    name: 'Brazilian Yellow Corn',
    category: 'Grains',
    price: 215.50,
    unit: 'MT',
    origin: 'Brazil',
    location: 'Onne Port',
    availability: '10,000 MT',
    deliveryTime: '5d',
    grade: 'YELLOW #2',
    tags: ['BULK', 'NON-GMO'],
    imageUrl: 'https://images.unsplash.com/photo-1551754655-cd27e38d2076?w=600',
    description: 'High-quality yellow corn suitable for animal feed and industrial processing. Competitive pricing for bulk shipments.',
    verified: true,
  ),
  Commodity(
    id: 'grade-a-maize',
    name: 'Grade A Yellow Maize',
    category: 'Grains',
    price: 480.00,
    unit: 'MT',
    origin: 'Nigeria',
    location: 'Borno State',
    availability: '800 MT',
    deliveryTime: '3d',
    grade: 'GRADE A',
    tags: ['CERTIFIED', 'DRY'],
    imageUrl: 'https://images.unsplash.com/photo-1551754655-cd27e38d2076?w=600',
    description: 'Clean, well-dried yellow maize with minimal moisture content. Ideal for human consumption and industrial use.',
    verified: true,
  ),
  Commodity(
    id: 'soya-beans-kano',
    name: 'Premium Soya Beans',
    category: 'Pulses',
    price: 520.00,
    unit: 'MT',
    origin: 'Nigeria',
    location: 'Kano State',
    availability: '1,200 MT',
    deliveryTime: '2d',
    grade: 'GRADE A',
    tags: ['HIGH PROTEIN', 'CERTIFIED'],
    imageUrl: 'assets/images/soya_beans.jpg',
    description: 'High-quality soya beans sourced from Kano. Rich in protein and ideal for oil extraction and animal feed.',
    verified: true,
  ),
  Commodity(
    id: 'groundnuts-katsina',
    name: 'Northern Groundnuts',
    category: 'Pulses',
    price: 680.00,
    unit: 'MT',
    origin: 'Nigeria',
    location: 'Katsina State',
    availability: '500 MT',
    deliveryTime: '4d',
    grade: 'GRADE A',
    tags: ['RAW', 'SHELLED'],
    imageUrl: 'assets/images/groundnuts.jpg',
    description: 'Freshly harvested, shelled groundnuts from the fertile lands of Katsina. Perfect for snacking or industrial use.',
    verified: true,
  ),
];
