import 'package:flutter/material.dart';
import 'package:fruit_hub/core/utils/app_colors.dart';
import 'package:fruit_hub/core/utils/app_images.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';

class FruitItem extends StatelessWidget {
  const FruitItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: ShapeDecoration(
          color: Color(0xFFF3F5F7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_outline),
              ),
            ),
            Positioned.fill(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Image.asset(Assets.imagesTest),
                  const SizedBox(height: 24),
                  ListTile(
                    title: Text(
                      'فراولة',
                      textAlign: TextAlign.right,
                      style: AppTextStyle.semiBold16,
                    ),
                    subtitle: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '30 جنية',
                            style: AppTextStyle.bold13.copyWith(
                              color: AppColors.scondaryColor,
                            ),
                          ),
                          TextSpan(
                            text: '/',
                            style: AppTextStyle.bold13.copyWith(
                              color: AppColors.lightScondaryColor,
                            ),
                          ),
                          TextSpan(
                            text: 'الكيلو',
                            style: AppTextStyle.semiBold13.copyWith(
                              color: AppColors.lightScondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: CircleAvatar(
                      backgroundColor: AppColors.primaryColor,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add, color: Colors.white),
                      ),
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
