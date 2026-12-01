
import '../models/food_model.dart';

// Store all food products using a List of Maps
const List<Map<String, dynamic>> foodData = [
  {
    'id': 'ayam-gepuk',
    'name': 'Ayam Gepuk',
    'category': 'Rice',
    'price': 12.90,
    'image': 'assets/foods/ayamgepuk.jpg',
    'description': 'Crispy smashed chicken served with rice and spicy sambal.',
    'isPopular': true,
  },
  {
    'id': 'nasi-kerabu',
    'name': 'Nasi Kerabu',
    'category': 'Rice',
    'price': 10.90,
    'image': 'assets/foods/nasikerabu.jpg',
    'description': 'Traditional blue rice served with fresh herbs and side dishes.',
    'isPopular': true,
  },
  {
    'id': 'nasi-dagang',
    'name': 'Nasi Dagang',
    'category': 'Rice',
    'price': 11.90,
    'image': 'assets/foods/nasidagang.jpg',
    'description': 'Traditional East Coast rice served with fish curry.',
    'isPopular': true,
  },
  {
    'id': 'nasi-lemak',
    'name': 'Nasi Lemak',
    'category': 'Rice',
    'price': 8.90,
    'image': 'assets/foods/nasilemak.jpg',
    'description': 'Coconut rice served with sambal and traditional accompaniments.',
    'isPopular': true,
  },
  {
    'id': 'char-kuey-teow',
    'name': 'Char Kuey Teow',
    'category': 'Noodles',
    'price': 12.90,
    'image': 'assets/foods/charkueyteow.jpg',
    'description': 'Wok-fried flat rice noodles with savoury sauce.',
    'isPopular': false,
  },
  {
    'id': 'laksa',
    'name': 'Laksa',
    'category': 'Noodles',
    'price': 9.90,
    'image': 'assets/foods/Laksa.jpg',
    'description': 'Malaysian noodles served in a flavourful laksa broth.',
    'isPopular': true,
  },
  {
    'id': 'maggi-celup',
    'name': 'Maggi Celup',
    'category': 'Noodles',
    'price': 8.50,
    'image': 'assets/foods/maggicelup.jpg',
    'description': 'Local-style noodles served hot with savoury broth.',
    'isPopular': false,
  },
  {
    'id': 'mee-goreng',
    'name': 'Mee Goreng Mamak',
    'category': 'Noodles',
    'price': 9.90,
    'image': 'assets/foods/meegorengmamak.jpg',
    'description': 'Mamak-style fried noodles with vegetables.',
    'isPopular': true,
  },
  {
    'id': 'teh-ais',
    'name': 'Teh O Ais',
    'category': 'Beverages',
    'price': 3.00,
    'image': 'assets/beverages/tehoais.jpg',
    'description': 'Refreshing chilled Malaysian tea.',
    'isPopular': true,
  },
  {
    'id': 'extra-joss',
    'name': 'Extra Joss Anggur',
    'category': 'Beverages',
    'price': 4.00,
    'image': 'assets/beverages/extrajossanggur.jpg',
    'description': 'Refreshing grape-flavoured drink.',
    'isPopular': false,
  },
];

// Convert the Map data into a list of FoodItem objects
final List<FoodItem> foodItems =
foodData.map((item) => FoodItem.fromMap(item)).toList();

// List of available food categories
const List<String> foodCategories = [
  'All',
  'Rice',
  'Noodles',
  'Beverages',
];
