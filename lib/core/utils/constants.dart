class Constants {
  // API URLs
  static const String baseUrl = 'https://example.com/api';
  
  // Asset Paths
  static const String imagePath = 'assets/images/';
  
  // Mock Data
  static const List<Map<String, dynamic>> mockProducts = [
    {
      'id': '1',
      'title': 'Elegant Dress',
      'description': 'A beautiful elegant dress for special occasions',
      'price': 129.99,
      'imageUrl': 'product1.svg',
      'isLocal': true,
    },
    {
      'id': '2',
      'title': 'Casual Shirt',
      'description': 'Comfortable casual shirt for everyday wear',
      'price': 49.99,
      'imageUrl': 'product2.svg',
      'isLocal': true,
    },
    {
      'id': '3',
      'title': 'Summer Hat',
      'description': 'Stylish summer hat to protect from the sun',
      'price': 29.99,
      'imageUrl': 'product1.svg',
      'isLocal': true,
    },
    {
      'id': '4',
      'title': 'Designer Bag',
      'description': 'Premium designer bag for fashion enthusiasts',
      'price': 199.99,
      'imageUrl': 'product2.svg',
      'isLocal': true,
    },
    {
      'id': '5',
      'title': 'Leather Shoes',
      'description': 'High-quality leather shoes for formal events',
      'price': 149.99,
      'imageUrl': 'product1.svg',
      'isLocal': true,
    },
    {
      'id': '6',
      'title': 'Silk Scarf',
      'description': 'Luxurious silk scarf with elegant patterns',
      'price': 39.99,
      'imageUrl': 'product2.svg',
      'isLocal': true,
    },
  ];
  
  static const List<Map<String, dynamic>> mockOffers = [
    {
      'id': '1',
      'title': 'Summer Sale',
      'description': '50% off on all summer collection',
      'imageUrl': 'offer1.svg',
      'isLocal': true,
    },
    {
      'id': '2',
      'title': 'New Arrivals',
      'description': 'Check out our latest fashion items',
      'imageUrl': 'offer1.svg',
      'isLocal': true,
    },
    {
      'id': '3',
      'title': 'Flash Sale',
      'description': 'Limited time offers on selected items',
      'imageUrl': 'offer1.svg',
      'isLocal': true,
    },
    {
      'id': '4',
      'title': 'Exclusive Collection',
      'description': 'Premium items for our valued customers',
      'imageUrl': 'offer1.svg',
      'isLocal': true,
    },
    {
      'id': '5',
      'title': 'Clearance',
      'description': 'Last chance to buy at discounted prices',
      'imageUrl': 'offer1.svg',
      'isLocal': true,
    },
  ];
}