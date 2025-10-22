
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shopping_app/application/bloc/login/login_bloc.dart';
import 'package:shopping_app/application/bloc/login/login_state.dart';
import 'package:shopping_app/domain/constants/app_colors.dart';
import 'package:shopping_app/domain/constants/app_text_styles.dart';
import 'package:shopping_app/domain/custom_widgets/custom_button.dart';
import 'package:shopping_app/domain/custom_widgets/custom_textformfield.dart';
import 'package:shopping_app/domain/custom_widgets/custom_validatior.dart';
import 'package:shopping_app/routes/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late AnimationController _logoController;
  late AnimationController _formController;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _formController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _formController.forward();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _formController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 100.w,
        height: 100.h,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(18, 255, 243, 224),
              Color.fromARGB(17, 255, 224, 178),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: BlocProvider(
              create: (_) => LoignCubit(),
              child: BlocConsumer<LoignCubit, LoginState>(
                listener: (context, state) {
                  if (state.errorMessage != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.errorMessage!)),
                    );
                  }
                  if(state.isSuccess){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Login successfully")),
                    );
                    context.go(RouteNames.bottomSheet);
                  }
                },
                builder: (context, state) {
                  final cubit = context.read<LoignCubit>();
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                      vertical: 2.h,
                    ),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 2.h),

                          // Animated Logo
                          AnimatedBuilder(
                            animation: _logoController,
                            builder: (context, child) {
                              return Opacity(
                                opacity: _logoController.value,
                                child: Transform.translate(
                                  offset: Offset(
                                    0,
                                    -50 + _logoController.value * 50,
                                  ),
                                  child: child,
                                ),
                              );
                            },
                            child: Image.asset(
                              'assets/img/freed.png',
                              height: 20.h,
                            ),
                          ),

                          // Form Card
                          AnimatedBuilder(
                            animation: _formController,
                            builder: (context, child) {
                              return Opacity(
                                opacity: _formController.value,
                                child: Transform.translate(
                                  offset: Offset(
                                    0,
                                    50 * (1 - _formController.value),
                                  ),
                                  child: child,
                                ),
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 5.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Welcome Back',
                                    style: FontStyles.instance.intel_25Bold
                                        .copyWith(color: AppColors.primary),
                                  ),
                                  SizedBox(height: 1.h),
                                  Text(
                                    'Login to continue',
                                    style: FontStyles.instance.intel_14Medium
                                        .copyWith(color: Colors.grey.shade600),
                                  ),
                                  SizedBox(height: 3.h),

                                  // Email
                                  CustomTextFormField(
                                    controller: emailController,
                                    hintText: 'Enter email',
                                    focusedBorderColor: Colors.grey.shade400,
                                    cursorColor: Colors.grey.shade600,
                                    onChanged: cubit.emailChanged,
                                    validator: AppValidators.validateEmail,
                                  ),
                                  SizedBox(height: 2.h),

                                  // Password
                                  CustomTextFormField(
                                    controller: passwordController,
                                    hintText: 'Enter password',
                                    focusedBorderColor: Colors.grey.shade400,
                                    cursorColor: Colors.grey.shade600,
                                    obscureText: state.obscureText,
                                    onChanged: cubit.passwordChanged,
                                    validator: AppValidators.validatePassword,
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        cubit.togglePasswordVisiblity(
                                          state.obscureText,
                                        );
                                      },

                                      icon: Icon(
                                        state.obscureText
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 3.h),

                                  // Login Button
                                  CustomButton(
                                    text: state.isLoading
                                        ? "Logging In..."
                                        : "Log In",
                                    color: AppColors.primary,
                                    onPressed: state.isLoading
                                        ? null
                                        : () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              cubit.submitLogin();
                                            }
                                          },
                                  ),

                                  SizedBox(height: 2.h),

                                  // Register Redirect
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Don't have an account? ",
                                        style:
                                            FontStyles.instance.intel_12Medium,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          context.push('/register');
                                        },
                                        child: Text(
                                          'Register here',
                                          style: FontStyles
                                              .instance
                                              .intel_13Bold
                                              .copyWith(
                                                color: AppColors.primary,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
