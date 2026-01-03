import 'package:flutter/material.dart';

class AdviceFields extends StatelessWidget {
  final String advice;
  static String emptyAdviceText = 'No advice available at the moment.';
  const AdviceFields({super.key, required this.advice});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Material(
      elevation: 20,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: themeData.colorScheme.onPrimary,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Text(
            advice.isNotEmpty ? '''"$advice"''' : emptyAdviceText,
            style: themeData.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
