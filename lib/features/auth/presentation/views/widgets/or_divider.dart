import 'package:flutter/material.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0xFFDDDFDF),
          ),
        ),
        SizedBox(
          width: 18,
        ),
        Text('أو',
        textAlign: TextAlign.center,
        style: AppTextStyle.semiBold16,
        ),
        SizedBox(
          width: 18,
        ),
         Expanded(child: Divider(color: Color(0xFFDDDFDF)))
      ],
    );
  }
}
