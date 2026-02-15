import '../models/product.dart';
import '../models/category.dart';

class ProductRepository {
  static List<Category> getCategories() {
    return [
      Category(id: 'all', name: 'All', icon: '🏠'),
      Category(id: 'electronics', name: 'Electronics', icon: '📱'),
      Category(id: 'fashion', name: 'Fashion', icon: '👕'),
      Category(id: 'home', name: 'Home', icon: '🏡'),
      Category(id: 'beauty', name: 'Beauty', icon: '💄'),
      Category(id: 'sports', name: 'Sports', icon: '⚽'),
      Category(id: 'books', name: 'Books', icon: '📚'),
    ];
  }

  static List<Product> getProducts() {
    return [
      Product(
        id: '1',
        name: 'Premium Wireless Headphones',
        description: 'Experience immersive sound with our premium wireless headphones. Featuring active noise cancellation, 30-hour battery life, and ultra-comfortable ear cushions. Perfect for music lovers and professionals alike.',
        price: 199.99,
        originalPrice: 299.99,
        images: [
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800',
          'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=800',
          'https://images.unsplash.com/photo-1524678606370-a47ad25cb82a?w=800',
        ],
        category: 'electronics',
        rating: 4.8,
        reviewCount: 2456,
        isTrending: true,
        stock: 50,
      ),
      Product(
        id: '2',
        name: 'Smart Watch Pro',
        description: 'Stay connected with the Smart Watch Pro. Track your fitness, receive notifications, and make calls right from your wrist. Water-resistant and featuring a stunning AMOLED display.',
        price: 349.99,
        originalPrice: 449.99,
        images: [
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800',
          'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=800',
        ],
        category: 'electronics',
        rating: 4.6,
        reviewCount: 1823,
        isTrending: true,
        stock: 35,
      ),
      Product(
        id: '3',
        name: 'Designer Leather Jacket',
        description: 'Elevate your style with this premium leather jacket. Crafted from genuine leather with a modern slim fit design. Features multiple pockets and a soft inner lining.',
        price: 299.99,
        originalPrice: 399.99,
        images: [
          'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=800',
          'https://images.unsplash.com/photo-1520975954732-35dd22299614?w=800',
        ],
        category: 'fashion',
        rating: 4.7,
        reviewCount: 892,
        isTrending: true,
        stock: 20,
      ),
      Product(
        id: '4',
        name: 'Minimalist Running Shoes',
        description: 'Lightweight and breathable running shoes designed for maximum comfort. Features responsive cushioning and superior grip for all terrains.',
        price: 129.99,
        originalPrice: 169.99,
        images: [
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800',
          'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=800',
        ],
        category: 'sports',
        rating: 4.5,
        reviewCount: 3421,
        isTrending: true,
        stock: 100,
      ),
      Product(
        id: '5',
        name: 'Organic Skincare Set',
        description: 'Complete skincare routine with organic ingredients. Includes cleanser, toner, serum, and moisturizer. Suitable for all skin types.',
        price: 89.99,
        originalPrice: 119.99,
        images: [
          'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=800',
          'https://images.unsplash.com/photo-1570194065650-d99fb4b38b17?w=800',
        ],
        category: 'beauty',
        rating: 4.9,
        reviewCount: 1567,
        isTrending: false,
        stock: 75,
      ),
      Product(
        id: '6',
        name: 'Modern Table Lamp',
        description: 'Contemporary table lamp with adjustable brightness. Features wireless charging base and minimalist Scandinavian design.',
        price: 79.99,
        originalPrice: 99.99,
        images: [
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=800',
          'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800',
        ],
        category: 'home',
        rating: 4.4,
        reviewCount: 678,
        isTrending: false,
        stock: 45,
      ),
      Product(
        id: '7',
        name: 'Bestseller Novel Collection',
        description: 'Collection of 5 award-winning novels from acclaimed authors. Perfect for book lovers seeking captivating stories.',
        price: 49.99,
        originalPrice: 74.99,
        images: [
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800',
          'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=800',
        ],
        category: 'books',
        rating: 4.8,
        reviewCount: 2134,
        isTrending: false,
        stock: 200,
      ),
      Product(
        id: '8',
        name: 'Professional Camera Lens',
        description: '50mm f/1.4 prime lens for stunning portraits. Features fast autofocus and exceptional low-light performance.',
        price: 599.99,
        originalPrice: 799.99,
        images: [
          'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=800',
          'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=800',
        ],
        category: 'electronics',
        rating: 4.9,
        reviewCount: 456,
        isTrending: true,
        stock: 15,
      ),
      Product(
        id: '9',
        name: 'Vintage Denim Jacket',
        description: 'Classic vintage-style denim jacket with modern comfort. Features distressed details and adjustable waist tabs.',
        price: 89.99,
        originalPrice: 129.99,
        images: [
          'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=800',
          'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=800',
        ],
        category: 'fashion',
        rating: 4.3,
        reviewCount: 1234,
        isTrending: false,
        stock: 60,
      ),
      Product(
        id: '10',
        name: 'Yoga Mat Premium',
        description: 'Extra thick eco-friendly yoga mat with alignment lines. Non-slip surface and includes carrying strap.',
        price: 59.99,
        originalPrice: 79.99,
        images: [
          'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800',
          'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800',
        ],
        category: 'sports',
        rating: 4.6,
        reviewCount: 987,
        isTrending: false,
        stock: 80,
      ),
      Product(
        id: '11',
        name: 'Luxury Perfume Set',
        description: 'Exclusive collection of three signature fragrances. Long-lasting scents perfect for any occasion.',
        price: 149.99,
        originalPrice: 199.99,
        images: [
          'https://images.unsplash.com/photo-1541643600914-78b084683601?w=800',
          'https://images.unsplash.com/photo-1587017539504-67cfbddac569?w=800',
        ],
        category: 'beauty',
        rating: 4.7,
        reviewCount: 765,
        isTrending: true,
        stock: 40,
      ),
      Product(
        id: '12',
        name: 'Cozy Throw Blanket',
        description: 'Ultra-soft fleece throw blanket perfect for cold nights. Machine washable and available in multiple colors.',
        price: 39.99,
        originalPrice: 54.99,
        images: [
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800',
          'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=800',
        ],
        category: 'home',
        rating: 4.5,
        reviewCount: 2345,
        isTrending: false,
        stock: 150,
      ),
    ];
  }

  static List<Product> getTrendingProducts() {
    return getProducts().where((product) => product.isTrending).toList();
  }

  static List<Product> getProductsByCategory(String categoryId) {
    if (categoryId == 'all') {
      return getProducts();
    }
    return getProducts().where((product) => product.category == categoryId).toList();
  }

  static List<Product> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return getProducts().where((product) {
      return product.name.toLowerCase().contains(lowercaseQuery) ||
          product.description.toLowerCase().contains(lowercaseQuery) ||
          product.category.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}