import 'package:flutter/material.dart';
import '../widgets/image_carousel.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<String> imagePaths = [
    'assets/children/child1.jpg',
    'assets/children/child2.jpg',
    'assets/children/child3.jpg',
    'assets/children/child4.jpg',
    'assets/children/child5.jpg',
    'assets/children/child6.jpg',
    'assets/children/child7.jpg',
    'assets/children/child8.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image slider at the top
          ImageCarousel(imagePaths: imagePaths),
          const SizedBox(height: 20),
          // ... (rest of your about/mission content)
        ],
      ),
    );
  }
}
