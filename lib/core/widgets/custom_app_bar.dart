import 'package:flutter/material.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';

AppBar buildAppBar(context, {required String title,bool showBackButton = true}) {
  return AppBar(
    automaticallyImplyLeading: showBackButton,
    backgroundColor: Colors.white,
    leading:showBackButton ? GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child:Icon(Icons.arrow_back_ios_new),
    ):null,
    centerTitle: true,
    title: Text(title, textAlign: TextAlign.center, style: AppTextStyle.bold19),
  );
}
