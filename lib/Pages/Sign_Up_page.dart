import 'package:flutter/material.dart';
import 'package:flutter_application_1/Auth/Auth_State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'Custom_Widgets.dart';
import 'Sign_up_Login_page.dart';
import 'Main_page.dart';
import '../Auth/Auth_Cudit.dart'; // Make sure to import DatabaseHelper

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم تسجيل الدخول بنجاح'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 1),
            ),
          );
          Future.delayed(const Duration(seconds: 1), () {
            navigateToNextPage(context, const MainPage());
          });
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: CustomScaffold(
        backgroundImagePath: 'assets/Sign in - Email.png',
        appBar: AppBar(
          backgroundColor: const Color(0xFFB8FF01),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: Color(0xFF6026E2)),
              onPressed: () {
                navigateToNextPage(context, const SignUpLoginPage());
              },
            ),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(height: screenHeight * 0.02),

                        FlexibleTextBlock(
                          title: 'انشاء حساب',
                          subtitle: 'يرجى ادخال بياناتك لانشاء حساب جديد',
                          titleFontSize: 31,
                          titleFont: GoogleFonts.almarai,
                          subtitleFontSize: 18,
                          subtitleFont: GoogleFonts.almarai,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          titleColor: const Color(0xFF6026E2),
                          subtitleColor: const Color(0xFF6026E2),
                        ),

                        SizedBox(
                          height: screenHeight * 0.13,
                        ), // Slightly smaller gap because there are more fields

                        CustomUsernameTextBox(
                          controller: _usernameController,
                          boxColor: Colors.white,
                          height: 58,
                          textColor: Colors.black87,
                          fontSize: 16,
                          textStyle: GoogleFonts.almarai(),
                        ),
                        const SizedBox(height: 12),
                        CustomEmailTextBox(
                          controller: _emailController,
                          boxColor: Colors.white,
                          height: 58,
                          textColor: Colors.black87,
                          fontSize: 16,
                          textStyle: GoogleFonts.almarai(),
                        ),
                        const SizedBox(height: 12),
                        CustomPasswordTextBox(
                          controller: _passwordController,
                          initialObscure: _obscurePassword,
                          onToggleVisibility: _togglePasswordVisibility,
                          height: 58,
                          boxColor: Colors.white,
                          iconPosition: IconPosition.left,
                          iconColor: Colors.deepPurple,
                          textStyle: GoogleFonts.almarai(
                            fontSize: 16,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          onPressed: () {
                            final cubit = context.read<AuthCubit>();
                            cubit.registerUser(
                              username: _usernameController.text.trim(),
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                            );
                          },
                          text: 'إنشاء حساب',
                          height: 55,
                          backgroundColor: const Color(0xFFB8FF01),
                          textStyle: GoogleFonts.almarai(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Expanded(
                              child: Divider(
                                color: Colors.white,
                                thickness: 1,
                                endIndent: 8.0,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                'أو باستخدام',
                                style: GoogleFonts.almarai(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const Expanded(
                              child: Divider(
                                color: Colors.white,
                                thickness: 1,
                                indent: 8.0,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          onPressed: () {
                            // ... SnackBar logic
                          },
                          text: 'Google',
                          width:
                              double
                                  .infinity, // Match the sign-in page's full width button
                          height: 60,
                          icon: const FaIcon(
                            FontAwesomeIcons.google,
                            color: Color(0xFF4285F4),
                            size: 24,
                          ),
                          backgroundColor: Colors.white,
                          textStyle: GoogleFonts.almarai(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                       
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
