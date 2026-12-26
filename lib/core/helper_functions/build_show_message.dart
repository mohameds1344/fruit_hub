import 'package:flutter/material.dart';



void showSuccessMessage(BuildContext context, String message) {
  _showMessage(context, message, Colors.green);
}

void showErrorMessage(BuildContext context, String message) {
  _showMessage(context, message, Colors.red);
}

void _showMessage(BuildContext context, String message, Color color) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(
    SnackBar(
      content: Text(message, textAlign: TextAlign.center),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ),
  );
}
