import 'package:flutter/material.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/best_selling_grid_view.dart';

class BestSellingViewBody extends StatelessWidget {
  const BestSellingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
      
          SliverToBoxAdapter(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [SizedBox(
                height: 24,
              ),
              Text('الأكثر مبيعًا',
              textAlign:TextAlign.right,
              style: AppTextStyle.bold16,),
              SizedBox(
                height: 20,
              )
              ],
            ),
          ),
                  BestSellingGridView(),
        ],
      ),
    );
  }
}
