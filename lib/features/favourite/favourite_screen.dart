import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noteit/core/theme/app_text_styles.dart';
import 'package:noteit/features/home/api/api_cubit/api_logic.dart';
import 'package:noteit/features/home/api/api_cubit/api_state.dart';
import 'package:noteit/features/home/widgets/custome_food_card.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 15),
        child: Column(
          children: [
            Row(
              children: const [
                Text("My Favourites", style: AppTextStyles.sectionTitle),
              ],
            ),
            const SizedBox(height: 20),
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
    );
  }
}
