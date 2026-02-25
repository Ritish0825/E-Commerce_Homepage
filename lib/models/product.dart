class Product {
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String description;

  const Product({
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.name,
    required this.price,
    this.oldPrice,
    this.isFavorite = false,
  });
}

final List<Product> products = [
  const Product(
    name: 'X Lows MADAGASCAR',
    category: 'Footwear',
    price: 125.00,
    oldPrice: 187.00,
    imageUrl: 'assets/images/shoe.jpg',
    description: 'X Lows MADAGASCAR sneakers combine modern '
        'style with everyday comfort. Designed with a sleek low-top look and cushioned support, '
        'they are perfect for daily wear. Lightweight, durable, and versatile—ideal for casual outfits and active days. 👟',
  ),
  const Product(
    name: 'Hp Laptop',
    category: 'Electronics',
    price: 1050.00,
    oldPrice: 1275.00,
    imageUrl: 'assets/images/laptop.jpg',
    description: 'The HP laptop offers smooth performance and a sleek design for everyday use. '
        'Perfect for work, study, and entertainment on the go. 💻',
  ),
  const Product(
    name: 'Jordan Shoes',
    category: 'Footwear',
    price: 99.00,
    oldPrice: 149.00,
    imageUrl: 'assets/images/shoe2.jpg',
    description: 'Jordan shoes combine iconic style with premium comfort and performance. '
        'Designed for confidence on and off the court, '
        'they deliver standout looks with all-day support. 👟',
  ),
  const Product(
    name: 'Puma Shoes',
    category: 'Footwear',
    price: 75.00,
    oldPrice: 129.00,
    imageUrl: 'assets/images/shoes2.jpg',
    description: 'Puma shoes offer a perfect blend of sporty style and everyday comfort. '
        'Lightweight, durable, and designed for performance, '
        'they’re ideal for both casual wear and active lifestyles. 👟',
  ),
  const Product(
    name: 'iphone 17 pro',
    category: 'Electronics',
    price: 1850.00,
    oldPrice: 1949.00,
    imageUrl: 'assets/images/iphone17.jpg',
    description: 'iPhone 17 Pro offers powerful performance and a premium design. '
        'Built for smooth speed and stunning photos in everyday use. 📱',
  ),
  const Product(
    name: 'Sleeve Henley T-Shirt',
    category: 'Cloths',
    price: 520.00,
    oldPrice: 750.00,
    imageUrl: 'assets/images/shirt1.jpg',
    description: 'Sleeve Henley T-Shirt features a classic buttoned neckline with a comfortable, stylish fit. '
        'Perfect for casual wear, it offers a soft feel and effortless everyday look. 👕',
  ),
  const Product(
    name: 'Floral Printed Frock Dress',
    category: 'Cloths',
    price: 135.00,
    oldPrice: 199.00,
    imageUrl: 'assets/images/dress.jpg',
    description: 'Floral Printed Frock Dress with a beautiful floral design and comfortable fit. '
        'Perfect for a fresh, stylish everyday look. 🌸',
  ),

];
