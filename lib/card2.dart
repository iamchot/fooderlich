import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card2 extends StatelessWidget {
  const Card2({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AuthorCard - Row at the top
            const AuthorCard(),
            // Smoothie image section
            Expanded(
              child: Stack(
                children: [
                  // Smoothie background image
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(10.0),
                        bottomRight: Radius.circular(10.0),
                      ),
                      child: Image.asset(
                        'assets/images/smoothie.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // "Smoothies" text (vertical on the left)
                  Positioned(
                    left: 16,
                    top: 80,
                    child: RotatedBox(
                      quarterTurns: -1,
                      child: Text(
                        'Smoothies',
                        style: FooderlichTheme.darkTextTheme.headlineMedium,
                      ),
                    ),
                  ),
                  // "Recipe" text at the bottom right
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Text(
                      'Recipe',
                      style: FooderlichTheme.darkTextTheme.headlineMedium,
                    ),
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

// AuthorCard widget
class AuthorCard extends StatelessWidget {
  const AuthorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // CircleImage - Profile picture
          const CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage('assets/images/monkey.webp'),
          ),
          const SizedBox(width: 12),
          // Column with name and title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monkey',
                  style: FooderlichTheme.lightTextTheme.titleMedium,
                ),
                Text(
                  'Smoothie Connoisseur',
                  style: FooderlichTheme.lightTextTheme.bodyMedium,
                ),
              ],
            ),
          ),
          // Favorite IconButton
          IconButton(
            icon: const Icon(Icons.favorite_border),
            color: Colors.grey,
            iconSize: 30,
            onPressed: () {
              // Handle favorite action
            },
          ),
        ],
      ),
    );
  }
}
