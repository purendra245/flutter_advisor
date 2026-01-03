import 'package:flutter/material.dart';
import '../../core/services/theme_service.dart';
// import 'package:flutter_advisor/application/pages/advice/bloc/advicer_bloc.dart';
import 'cubit/advicer_cubit.dart';
import 'widgets/advice_fields.dart';
import 'widgets/custom_button.dart';
import 'widgets/error_msg.dart';
import '../../../data/injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class AdvicePageWrapperProvider extends StatelessWidget {
  const AdvicePageWrapperProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // create: (context) => AdvicerBloc(),
      create: (context) => getIt<AdvicerCubit>(),
      child: AdvicePage(),
    );
  }
}

class AdvicePage extends StatelessWidget {
  const AdvicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Adviser', style: themeData.textTheme.headlineLarge),
        centerTitle: true,
        actions: [
          Switch(
            value: Provider.of<ThemeService>(context).isDarkModeOn,
            onChanged: (_) {
              Provider.of<ThemeService>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 50),
        child: Column(
          children: [
            Expanded(
              child: Center(
                // child: BlocBuilder<AdvicerBloc, AdvicerState>(
                child: BlocBuilder<AdvicerCubit, AdvicerCubitState>(
                  builder: (context, state) {
                    if (state is AdvicerInitial) {
                      return Text(
                        'Your advice is loading for you!',
                        style: themeData.textTheme.headlineLarge,
                      );
                    } else if (state is AdvicerStateLoading) {
                      return CircularProgressIndicator(
                        color: themeData.colorScheme.secondary,
                      );
                    } else if (state is AdvicerStateLoaded) {
                      return AdviceFields(advice: state.advice);
                    } else if (state is AdvicerStateError) {
                      return ErrorMsg(message: state.errorMessage);
                    }

                    return Container();
                  },
                ),
              ),
            ),
            SizedBox(
              height: 200,
              child: Center(
                child: CustomButton(
                  onTap: () =>
                      BlocProvider.of<AdvicerCubit>(context).adviseRequested(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
