import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/Sign_up_Login_page.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Custom_Widgets.dart';
import 'Main_page.dart';
import '../Auth/Auth_Cudit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/Auth/Auth_State.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }
@override
  Widget build(BuildContext context) {
    // Helper variable to make the code cleaner
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          navigateToNextPage(context, const MainPage()); // or HomePage
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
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
                          title: 'تسجيل الدخول',
                          subtitle:
                              'الرجاء ادخال البريد الالكتروني ورمز المرور الخاص بك',
                          titleFontSize: 31,   // Font size remains unchanged
                          titleFont: GoogleFonts.almarai,
                          subtitleFontSize: 18, // Font size remains unchanged
                          subtitleFont: GoogleFonts.almarai,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          titleColor: const Color(0xFF6026E2),
                          subtitleColor: const Color(0xFF6026E2),
                        ),

                        
                        // --- CHANGE 2: A LARGER, FIXED-PERCENTAGE SPACE TO SEPARATE GROUPS ---
                        // This creates the main gap between your title and the input fields.
                        // This is the value you can adjust to move the inputs up or down.
                        SizedBox(height: screenHeight * 0.11),



                        // --- This is the Input Group ---
                        CustomEmailTextBox(
                          boxColor: Colors.white,
                          height: 58,
                          controller: _emailController,
                          textColor: Colors.black87,
                          fontSize: 16,
                          textStyle: GoogleFonts.almarai(),
                        ),
                        const SizedBox(height: 20),
                        CustomPasswordTextBox(
                          controller: _passwordController,
                          initialObscure: _obscurePassword,
                          iconPosition: IconPosition.left,
                          height: 58,
                          onToggleVisibility: _togglePasswordVisibility,
                          boxColor: Colors.white,
                          iconColor: Colors.deepPurple,
                          textStyle: GoogleFonts.almarai(
                            fontSize: 16,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                          hintAlignment: Alignment.topRight,
                          hintPadding: const EdgeInsets.only(
                            right: 32,
                            top: 14,
                          ),
                          inputTextAlign: TextAlign.left,
                          inputPadding: const EdgeInsets.symmetric(
                            vertical: 20,
                          ),
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          onPressed: () {
                            final email = _emailController.text.trim();
                            final password = _passwordController.text;
                            context.read<AuthCubit>().loginUser(
                                  email: email,
                                  password: password,
                                );
                          },
                          text: 'تسجيل الدخول',
                          height: 60,
                          backgroundColor: const Color(0xFFB8FF01),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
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
                                indent: 8,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'هذه الميزة غير متوفرة حاليا',
                                  textAlign: TextAlign.center,
                                ),
                                duration: Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.black87,
                              ),
                            );
                          },
                          text: 'Google',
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
