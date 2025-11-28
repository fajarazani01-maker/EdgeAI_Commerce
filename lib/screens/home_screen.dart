import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/edge_ai_badge.dart';
import '../widgets/image_with_fallback.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildQuickAccess(context),
                    _buildSuggestedProducts(context),
                    _buildRecentlyViewed(context),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 0),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good Morning',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your personalized store',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bolt, size: 12, color: Colors.green.shade600),
                    const SizedBox(width: 4),
                    Text(
                      '35% faster',
                      style: TextStyle(fontSize: 12, color: Colors.green.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const EdgeAIBadge(
            variant: EdgeAIBadgeVariant.detailed,
            showSpeed: true,
            showPrivacy: true,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccess(BuildContext context) {
    final categories = [
      {'name': 'Electronics', 'icon': '⚡', 'color': Colors.blue.shade100, 'textColor': Colors.blue.shade700},
      {'name': 'Fashion', 'icon': '👔', 'color': Colors.pink.shade100, 'textColor': Colors.pink.shade700},
      {'name': 'Sports', 'icon': '⚽', 'color': Colors.green.shade100, 'textColor': Colors.green.shade700},
      {'name': 'Home', 'icon': '🏠', 'color': Colors.orange.shade100, 'textColor': Colors.orange.shade700},
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, size: 16, color: Colors.indigo.shade600),
              const SizedBox(width: 8),
              const Text(
                'Quick Access',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                'Auto-arranged for you',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: categories.map((cat) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, '/products'),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade100),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: cat['color'] as Color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                cat['icon'] as String,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            cat['name'] as String,
                            style: const TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestedProducts(BuildContext context) {
    final products = [
      {
        'id': '1',
        'name': 'Ultra Boost Sneakers',
        'price': '\$159',
        'image': 'https://images.unsplash.com/photo-1761575074217-f6049a1cb0df?w=400',
        'confidence': 95,
      },
      {
        'id': '2',
        'name': 'Wireless Headphones Pro',
        'price': '\$249',
        'image': 'https://images.unsplash.com/photo-1695634463848-4db4e47703a4?w=400',
        'confidence': 92,
      },
      {
        'id': '3',
        'name': 'Smart Watch Elite',
        'price': '\$399',
        'image': 'https://images.unsplash.com/photo-1668069225941-37356a72faac?w=400',
        'confidence': 88,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.trending_up, size: 16, color: Colors.indigo.shade600),
                      const SizedBox(width: 8),
                      const Text(
                        'Suggested for You',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Based on your browsing patterns',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/products'),
                child: Row(
                  children: [
                    Text('All', style: TextStyle(color: Colors.indigo.shade600)),
                    Icon(Icons.chevron_right, size: 16, color: Colors.indigo.shade600),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...products.map((product) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, '/product/${product['id']}'),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ImageWithFallback(
                          imageUrl: product['image'] as String,
                          width: 96,
                          height: 96,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    product['name'] as String,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Icon(Icons.star, size: 16, color: Colors.yellow.shade700),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const EdgeAIBadge(variant: EdgeAIBadgeVariant.compact),
                                const SizedBox(width: 8),
                                Text(
                                  '${product['confidence']}% match',
                                  style: TextStyle(fontSize: 12, color: Colors.green.shade600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product['price'] as String,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildRecentlyViewed(BuildContext context) {
    final products = [
      {
        'id': '4',
        'name': 'Minimalist Backpack',
        'image': 'https://images.unsplash.com/photo-1591534577302-1696205bb2bc?w=400',
      },
      {
        'id': '5',
        'name': 'Polarized Sunglasses',
        'image': 'https://images.unsplash.com/photo-1663585703603-9be01a72a62a?w=400',
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Colors.grey.shade600),
              const SizedBox(width: 8),
              const Text(
                'Recently Viewed',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, '/product/${product['id']}'),
                    child: SizedBox(
                      width: 128,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: ImageWithFallback(
                              imageUrl: product['image'] as String,
                              width: 128,
                              height: 128,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            product['name'] as String,
                            style: const TextStyle(fontSize: 14),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
