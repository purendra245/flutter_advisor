import 'package:flutter/material.dart';
//import 'package:flutter_advisor/application/pages/advice/bloc/advicer_bloc.dart';

class CustomButton extends StatelessWidget {
  final Function? onTap;
  const CustomButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return InkResponse(
      onTap: () => onTap?.call(),

      // BlocProvider.of<AdvicerBloc>(
      //   context,
      // ).add(AdvicerRequestedEvent(param: "Getting your advice")),
      child: Material(
        elevation: 20,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: themeData.colorScheme.secondary,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Text('Get Advice', style: themeData.textTheme.headlineLarge),
          ),
        ),
      ),
    );
  }
}
