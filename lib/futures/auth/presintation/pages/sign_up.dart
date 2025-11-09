import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/routes/app_pages.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:cosmic_app/futures/auth/presintation/cubit/auth_cubit.dart';
import 'package:cosmic_app/futures/auth/presintation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImage.background1),
            fit: BoxFit.cover,
          ),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Image.asset(AppImage.logo)],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(48),
                height: MediaQuery.sizeOf(context).height / 1.4,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 16,
                      color: AppColors.pureBlack,
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Sign Up", style: AppTextStyle.H1),
                    SizedBox(height: 24),
                    TextFormField(
                      controller: nameController,
                      cursorColor: AppColors.wihte,
                      cursorErrorColor: Colors.red,
                      style: AppTextStyle.H6.copyWith(color: AppColors.wihte),
                      decoration: InputDecoration(
                        label: Text(
                          "  Name",
                          style: AppTextStyle.H6.copyWith(
                            color: AppColors.stroke,
                          ),
                        ),
                        fillColor: AppColors.darkBG,
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.stroke),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.wihte),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                      keyboardType: TextInputType.streetAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24),
                    TextFormField(
                      controller: emailController,
                      cursorColor: AppColors.wihte,
                      cursorErrorColor: Colors.red,
                      style: AppTextStyle.H6.copyWith(color: AppColors.wihte),
                      decoration: InputDecoration(
                        label: Text(
                          "  Email",
                          style: AppTextStyle.H6.copyWith(
                            color: AppColors.stroke,
                          ),
                        ),
                        fillColor: AppColors.darkBG,
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.stroke),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.wihte),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                      keyboardType: TextInputType.streetAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        // Simple email pattern
                        const pattern =
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                        final regex = RegExp(pattern);
                        if (!regex.hasMatch(value)) {
                          return 'Enter a valid email address';
                        }
                        return null; // ✅ valid
                      },
                    ),
                    SizedBox(height: 24),
                    TextFormField(
                      controller: passwordController,
                      cursorColor: AppColors.wihte,
                      cursorErrorColor: Colors.red,
                      style: AppTextStyle.H6.copyWith(color: AppColors.wihte),
                      decoration: InputDecoration(
                        label: Text(
                          "  Password",
                          style: AppTextStyle.H6.copyWith(
                            color: AppColors.stroke,
                          ),
                        ),
                        fillColor: AppColors.darkBG,
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.stroke),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: AppColors.wihte),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(44),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters long';
                        }
                        if (!RegExp(r'[A-Z]').hasMatch(value)) {
                          return 'Password must contain at least one uppercase letter';
                        }
                        if (!RegExp(r'[a-z]').hasMatch(value)) {
                          return 'Password must contain at least one lowercase letter';
                        }
                        if (!RegExp(r'[0-9]').hasMatch(value)) {
                          return 'Password must contain at least one number';
                        }
                        if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
                          return 'Password must contain at least one special character (!, @, #, etc.)';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24),
                    BlocConsumer<FAuthCubit, FAuthState>(
                      builder: (context, state) {
                        if (state is FAuthLoading) {
                          return InkWell(
                            borderRadius: BorderRadius.circular(44),
                            onTap: null,
                            child: Container(
                              height: 44,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: AppColors.gridient,
                                borderRadius: BorderRadius.circular(44),
                              ),
                              child: Center(
                                child: Text(
                                  "Loading...",
                                  style: AppTextStyle.H2.copyWith(
                                    color: AppColors.wihte,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        return InkWell(
                          borderRadius: BorderRadius.circular(44),
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<FAuthCubit>().SignUp(
                                UserModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  pw: passwordController.text,
                                ),
                              );
                            }
                          },
                          child: Container(
                            height: 44,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: AppColors.gridient,
                              borderRadius: BorderRadius.circular(44),
                            ),
                            child: Center(
                              child: Text(
                                "Sign Up",
                                style: AppTextStyle.H2.copyWith(
                                  color: AppColors.wihte,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      listener: (context, state) {
                        if (state is FAuthSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                state.messege,
                                style: TextStyle(
                                  color: AppColors.green500,
                                  fontSize: 14,
                                ),
                              ),
                              backgroundColor: AppColors.green100,
                            ),
                          );
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppPages.signIn,
                            (route) => false,
                          );
                        } else if (state is FAuthError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              elevation: 10,
                              content: Text(
                                state.error,
                                style: TextStyle(
                                  color: AppColors.red500,
                                  fontSize: 14,
                                ),
                              ),
                              backgroundColor: AppColors.red100,
                            ),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width / 4,
                          child: Divider(color: AppColors.stroke),
                        ),
                        Text(
                          "or sign in using",
                          style: AppTextStyle.text.copyWith(
                            color: AppColors.stroke,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width / 4,
                          child: Divider(color: AppColors.stroke),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don’t have an account?",
                          style: AppTextStyle.text.copyWith(
                            color: AppColors.stroke,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              AppPages.signIn,
                            );
                          },
                          child: Text(
                            "Sign In",
                            style: AppTextStyle.text.copyWith(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
