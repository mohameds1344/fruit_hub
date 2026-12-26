import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruit_hub/core/utils/app_images.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: Padding(
        padding: const EdgeInsets.all(12),
        child: Container(
          width: 30,
          decoration: ShapeDecoration(
            color: Color(0xFFEEF8ED),
            shape: OvalBorder(),
          ),
          child: SvgPicture.asset(Assets.imagesNotification),
        ),
      ),
      leading: Image.asset(Assets.imagesPesronAvatar),
      title: Text(
        'صباح الخير !..',
        textAlign: TextAlign.right,
        style: AppTextStyle.regular16.copyWith(color: Color(0xFF949D9E)),
      ),
      subtitle: Text(
        'محمد صابر',
        textAlign: TextAlign.right,
        style: AppTextStyle.bold16,
      ),
    );
  }
}
