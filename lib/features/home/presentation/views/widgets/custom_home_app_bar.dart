import 'package:flutter/material.dart';
import 'package:fruit_hub/core/helper_functions/get_user.dart';
import 'package:fruit_hub/core/utils/app_images.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';
import 'package:fruit_hub/core/widgets/notification_widget.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: Padding(
        padding: const EdgeInsets.all(12),
        child: NotificationWidget(),
      ),
      leading: Image.asset(Assets.imagesPesronAvatar),
      title: Text(
        'صباح الخير !..',
        textAlign: TextAlign.right,
        style: AppTextStyle.regular16.copyWith(color: Color(0xFF949D9E)),
      ),
      subtitle: Text(
       getUser().name,
        textAlign: TextAlign.right,
        style: AppTextStyle.bold16,
      ),
    );
  }
}

