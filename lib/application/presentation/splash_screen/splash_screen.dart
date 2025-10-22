
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_app/application/bloc/splash/splash_cubit.dart';
import 'package:shopping_app/application/bloc/splash/splash_state.dart';
import 'package:shopping_app/domain/constants/app_colors.dart';
import 'package:shopping_app/domain/custom_widgets/custom_button.dart';
import 'package:shopping_app/routes/go_router.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit(),
      child: BlocBuilder<SplashCubit,SplashState>(
        builder: (context, state) {
          return Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedSwitcher(duration: const Duration(seconds: 2),
                  switchInCurve: Curves.easeInOut,
                  switchOutCurve: Curves.easeInOut,
                  child: Image.asset(
                    state.imagePath,
                    key: ValueKey<String>(state.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: SafeArea(
                    minimum: const EdgeInsets.only(bottom: 40),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 5,
                      ),

                      child: CustomButton(
                        text: "Get Started",
                        color: AppColors.cardBackground,
                        textColor: AppColors.success.withOpacity(.8),
                        onPressed: () {
                          context.push(RouteNames.loginScreen);
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
