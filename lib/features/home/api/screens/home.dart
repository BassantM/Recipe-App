import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noteit/core/theme/app_colors.dart';
import 'package:noteit/core/theme/app_text_styles.dart';
import 'package:noteit/features/favourite/favourite_screen.dart';
import 'package:noteit/features/home/api/api_cubit/api_logic.dart';
import 'package:noteit/features/home/api/api_cubit/api_state.dart';
import 'package:noteit/features/home/widgets/custome_category_button.dart';
import 'package:noteit/features/home/widgets/custome_food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = const [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Dessert',
    'Drinks',
  ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ResponseCubit>().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            /// Header
            Row(
              children: const [
                Icon(
                  Icons.wb_sunny_outlined,
                  size: 35,
                  color: AppColors.accent,
                ),
                Text(
                  " Good Morning",
                  style: TextStyle(
                    color: AppColors.bodyText,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Icon(Icons.shopping_cart),
              ],
            ),

            const SizedBox(height: 15),

            /// Category title
            Row(
              children: [
                const Text("Category", style: AppTextStyles.sectionTitle),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FavouriteScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "See All",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            /// Categories list
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CustomeCategoryButton(
                    text: categories[index],
                    isSelected: selectedIndex == index,
                    onTap: () => setState(() => selectedIndex = index),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            /// Products Grid
            Expanded(
              child: BlocConsumer<ResponseCubit, ResponseState>(
                listener: (context, state) {
                  if (state is FailedResponse) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.error)));
                  }
                },
                builder: (context, state) {
                  if (state is LoadingResponse) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is SuccessResponse) {
                    final products = state.products;

                    return GridView.builder(
                      itemCount: products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.75,
                          ),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return CustomeFoodCard(
                          title: product.title,
                          image: product.images.isNotEmpty
                              ? product.images.first
                              : '',
                          calories: "120 Kcal",
                          time: "15 min",
                          onFavoriteTap: () {
                            // add to favorite
                          },
                        );
                      },
                    );
                  }

                  return const Center(child: Text('No data'));
                },
              ),
            ),
          ],
        ),
      ),

      /// Bottom Nav
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.bodyText,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }
}
