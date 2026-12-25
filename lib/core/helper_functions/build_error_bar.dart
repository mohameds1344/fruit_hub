import 'package:flutter/material.dart';

void BuildErrorBar(BuildContext context, String messsage) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(messsage)));
}
