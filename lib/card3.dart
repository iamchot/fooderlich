import 'dart:ui';
import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/vegan.jpg',
                fit: BoxFit.cover,
              ),
            ),
            // Blur effect overlay
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bookmark Icon
                  const Icon(
                    Icons.bookmark_border,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  // Recipe Trends Title
                  Text(
                    'Recipe Trends',
                    style: FooderlichTheme.darkTextTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  // Wrap widget with Chip widgets
                  Wrap(
                    alignment: WrapAlignment.start,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Chip(
                        label: Text('Healthy',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Vegan',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Carrots',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Greens',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Wheat',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Pescetarian',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Mint',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Lemongrass',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Salad',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
                      ),
                      Chip(
                        label: Text('Water',
                            style: FooderlichTheme.darkTextTheme.bodyLarge),
                        backgroundColor: Colors.black.withOpacity(0.5),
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
