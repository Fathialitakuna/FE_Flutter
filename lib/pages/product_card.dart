import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D2541),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF2C3A5F),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '\$9.99 /kg',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text('Add to cart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top navigation (back + favorite)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleButton(Icons.arrow_back, onTap: () {
                    Navigator.pop(context);
                  }),
                  _circleButton(Icons.favorite, color: Colors.orange, iconColor: Colors.white, onTap: () {}),
                ],
              ),
              const SizedBox(height: 20),

              // Product Image
              Center(
                child: Image.asset(
                  'image/orange.png',
                  height: 160,
                ),
              ),
              const SizedBox(height: 20),

              // Product Name
              const Text(
                'Orange',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),

              // Rating, Time, Calorie
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.star, color: Colors.amber, size: 18),
                  SizedBox(width: 4),
                  Text('4.6 (567 reviews)', style: _infoStyle),
                  SizedBox(width: 16),
                  Icon(Icons.access_time, color: Colors.white70, size: 18),
                  SizedBox(width: 4),
                  Text('10 min', style: _infoStyle),
                  SizedBox(width: 16),
                  Icon(Icons.local_fire_department, color: Colors.orange, size: 18),
                  SizedBox(width: 4),
                  Text('32 kcal', style: _infoStyle),
                ],
              ),
              const SizedBox(height: 20),

              // Quantity Selector
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC857),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.remove, size: 16),
                    SizedBox(width: 8),
                    Text(
                      '2 kg',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.add, size: 16),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Product Description
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Product Description',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                'Mauris mus dignissim duis sed eget sit auctor fringilla. '
                'Cras laoreet tellus vulputate at. Vitae sit consectetur eleifend cursus. '
                'Sem luctus vel libero, donec Read more',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 80), // ruang ekstra biar gak mentok sama bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, {Color color = Colors.white, Color iconColor = Colors.black, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: iconColor),
      ),
    );
  }
}

// Custom text style for info bar
const TextStyle _infoStyle = TextStyle(
  color: Colors.white70,
  fontSize: 13,
);
