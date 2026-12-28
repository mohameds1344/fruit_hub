import 'package:flutter/material.dart';
import 'package:fruit_hub/core/widgets/search_textfield.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/best_selling_grid_view.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/best_selling_header.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/featured/feature_list.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(children: [CustomHomeAppBar(),
            SizedBox(
              height: 16,
            ),
             SearchTextfield(),
             const SizedBox(
              height: 12,
             ),
             FeatureList(),
             const SizedBox(height: 12),
             BestSellingHeader(),
             const SizedBox(height: 8),
             
             ]),
          ),
  
           BestSellingGridView(),
         
        ],
      ),
    );
  }
}
