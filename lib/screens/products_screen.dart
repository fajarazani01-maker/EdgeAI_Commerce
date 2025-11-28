import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/edge_ai_badge.dart';
import '../widgets/image_with_fallback.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String sortBy = 'adaptive';

  final products = [
    {
      'id': '1',
      'name': 'Ultra Boost Sneakers',
      'price': '\$159',
      'rating': 4.8,
      'image': 'https://images.unsplash.com/photo-1761575074217-f6049a1cb0df?w=400',
      'aiMatch': 95,
      'badge': 'Recommended by Edge AI',
    },
    {
      'id': '2',
      'name': 'Wireless Headphones Pro',
      'price': '\$249',
      'rating': 4.9,
      'image': 'https://images.unsplash.com/photo-1695634463848-4db4e47703a4?w=400',
      'aiMatch': 92,
      'badge': 'Top Pick',
    },
    {
      'id': '3',
      'name': 'Smart Watch Elite',
      'price': '\$399',
      'rating': 4.7,
      'image': 'https://images.unsplash.com/photo-1668069225941-37356a72faac?w=400',
      'aiMatch': 88,
    },
    {
      'id': '4',
      'name': 'Minimalist Backpack',
      'price': '\$89',
      'rating': 4.6,
      'image': 'https://images.unsplash.com/photo-1591534577302-1696205bb2bc?w=400',
      'aiMatch': 85,
    },
    {
      'id': '5',
      'name': 'Polarized Sunglasses',
      'price': '\$129',
      'rating': 4.5,
      'image': 'https://images.unsplash.com/photo-1663585703603-9be01a72a62a?w=400',
      'aiMatch': 82,
    },
    {
      'id': '6',
      'name': 'Professional Camera',
      'price': '\$1,299',
      'rating': 4.9,
      'image': 'https://images.unsplash.com/photo-1597865927834-dfa12950143c?w=400',
      'aiMatch': 78,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildAdaptiveNotice(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return _buildProductCard(products[index]);
                        },
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 2),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Products',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const EdgeAIBadge(),
          const SizedBox(height: 12),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.tune, size: 16),
                label: const Text('Filters'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.grey.shade700,
                  side: BorderSide(color: Colors.grey.shade200),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.indigo.shade50, Colors.purple.shade50],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.indigo.shade200),
                  ),
                  child: DropdownButton<String>(
                    value: sortBy,
                    isExpanded: true,
                    underline: const SizedBox(),
                    icon: Icon(Icons.keyboard_arrow_down, color: Colors.indigo.shade600),
                    style: TextStyle(fontSize: 14, color: Colors.indigo.shade700),
                    dropdownColor: Colors.white,
                    onChanged: (value) {
                      setState(() {
                        sortBy = value!;
                      });
                    },
                    items: const [
                      DropdownMenuItem(value: 'adaptive', child: Text('AI Recommended')),
                      DropdownMenuItem(value: 'price-low', child: Text('Price: Low to High')),
                      DropdownMenuItem(value: 'price-high', child: Text('Price: High to Low')),
                      DropdownMenuItem(value: 'rating', child: Text('Highest Rated')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAdaptiveNotice() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade50, Colors.purple.shade50],
        ),
        border: Border(bottom: BorderSide(color: Colors.indigo.shade100)),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, size: 16, color: Colors.indigo.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Layout auto-arranged based on your interaction patterns',
              style: TextStyle(fontSize: 14, color: Colors.indigo.shade700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/product/${product['id']}'),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ImageWithFallback(
                      imageUrl: product['image'] as String,
                    ),
                  ),
                ),
                if (product['badge'] != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.indigo.shade100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, size: 12, color: Colors.indigo.shade700),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              product['badge'] as String,
                              style: TextStyle(fontSize: 10, color: Colors.indigo.shade700),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star, size: 12, color: Colors.yellow.shade700),
                        const SizedBox(width: 4),
                        Text(
                          '${product['rating']}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'] as String,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product['price'] as String,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade600,
                        ),
                      ),
                      Text(
                        '${product['aiMatch']}% match',
                        style: TextStyle(fontSize: 12, color: Colors.green.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
