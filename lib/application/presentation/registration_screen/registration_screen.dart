
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_app/application/bloc/register/register_bloc.dart';
import 'package:shopping_app/application/bloc/register/register_event.dart';
import 'package:shopping_app/application/bloc/register/register_state.dart';
import 'package:shopping_app/domain/constants/app_colors.dart';
import 'package:shopping_app/domain/custom_widgets/custom_button.dart';
import 'package:shopping_app/domain/custom_widgets/custom_textformfield.dart';
import 'package:shopping_app/routes/go_router.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return BlocProvider(
      create: (_) => RegisterBloc(),
      child:   BlocListener<RegisterBloc, RegisterState>(
        listener: (context, state) {
          if (state.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Registration successfull')),
            );
            context.go(RouteNames.bottomSheet);
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage.toString())),
            );
          }
        },
        child:  Scaffold(
        body: Container(
          width: 100.w,
          height: 100.h,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(25, 255, 243, 224),
                Color.fromARGB(22, 255, 224, 178),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: _RegistrationForm(),
              ),
            ),
          ),
        ),
      ),
    ));
  }
}

class _RegistrationForm extends StatefulWidget {
  @override
  State<_RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<_RegistrationForm>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  late AnimationController _formAnimation;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();

    _formAnimation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _formAnimation.forward();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    _formAnimation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _formAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _formAnimation.value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - _formAnimation.value)),
            child: child,
          ),
        );
      },
      child: BlocBuilder<RegisterBloc, RegisterState>(
        builder: (context, state) {
          final cubit = context.read<RegisterBloc>();
          return Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 5.h),
                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  "Sign up to get started",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 5.h),

                // Name
                CustomTextFormField(
                  controller: nameController,
                  hintText: "Full Name",
                  onChanged: (value) {
                    cubit.add(NameChanged(value));
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2.h),
                // Email
                CustomTextFormField(
                  controller: emailController,
                  hintText: "Email",
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (value) {
                    cubit.add(EmailChanged(value));
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter email";
                    } else if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2.h),
                // Password
                CustomTextFormField(
                  controller: passwordController,
                  hintText: "Password",
                  obscureText: state.obscurePassword,
                  onChanged: (value) {
                    cubit.add(PasswordChanged(value));
                  },
                  suffixIcon: IconButton(
                    icon: Icon(
                      state.obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.grey.shade600,
                    ),
                    onPressed: () {
                      cubit.add(TogglePasswordVisibility());
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter password";
                    } else if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 4.h),

                // Register Button
                CustomButton(
                  text: "Register",
                  isLoading: state.isSubmitting,
                  color: AppColors.primary,
                  textColor: Colors.white,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      cubit.add(RegisterSubmitEvent());
                    }
                  },
                ),
                SizedBox(height: 2.h),

                // Login redirect
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: 16.sp),
                    ),
                    GestureDetector(
                      onTap: () => context.go('/login'),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
