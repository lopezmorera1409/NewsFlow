import 'package:flutter/material.dart';

import '../models/news_category.dart';
import '../services/auth_service.dart';
import '../widgets/animated_page_route.dart';
import '../widgets/category_card.dart';
import 'login_screen.dart';
import 'news_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () {
              AuthService.instance.logout();
              Navigator.of(context).pushAndRemoveUntil(
                FadeSlidePageRoute<void>(page: const LoginScreen()),
                (_) => false,
              );
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 600;
          final crossAxisCount = wide ? 3 : 2;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: wide ? 1.25 : 1.05,
            ),
            itemCount: NewsCategory.values.length,
            itemBuilder: (context, index) {
              final cat = NewsCategory.values[index];
              return CategoryCard(
                category: cat,
                onTap: () {
                  Navigator.of(context).push(
                    FadeSlidePageRoute<void>(
                      page: NewsListScreen(category: cat),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
