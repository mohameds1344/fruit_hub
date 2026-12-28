import 'package:flutter/material.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';
import 'package:fruit_hub/features/best_selling_fruit.dart/presentation/views/best_selling_view.dart';

class BestSellingHeader extends StatelessWidget {
  const BestSellingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'الأكثر مبيعًا',
          textAlign: TextAlign.right,
          style: AppTextStyle.bold16,
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, BestSellingView.roueName),
          child: Text(
            'المذيد',
            textAlign: TextAlign.center,
            style: AppTextStyle.regular13.copyWith(color: Color(0xFF949D9E)),
          ),
        ),
      ],
    );
  }
}
