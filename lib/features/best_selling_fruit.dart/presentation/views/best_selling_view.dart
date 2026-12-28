import 'package:flutter/material.dart';
import 'package:fruit_hub/core/widgets/build_view_app_bar.dart';
import 'package:fruit_hub/features/best_selling_fruit.dart/presentation/views/widgets/best_selling_view_body.dart';

class BestSellingView extends StatelessWidget {
  const BestSellingView({super.key});

  static const roueName = 'best_selling_view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildViewAppBar(context, title: 'الأكثر مبيعًا'),
      body: BestSellingViewBody(),
    );
  }
}
