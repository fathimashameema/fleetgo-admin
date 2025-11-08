import 'package:fleetgo_admin/presentation/widgets/login_form.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final passWordController = TextEditingController();
    final userNameController = TextEditingController();
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final isSmallScreen = screenWidth <= 991;
    final loginPasswordFieldId = 'login_password';

 
    return Scaffold(
      backgroundColor: TColors.headingTexts,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  SizedBox(
                    width: screenWidth * 0.25,
                    height: screenHeight * 0.25,
                    child: Image.asset(
                      'assets/images/admin_logo_white.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.3,
                    ),
                    child: LoginForm(
                      formKey: formKey,
                      isSmallScreen: isSmallScreen,
                      userNameController: userNameController,
                      loginPasswordFieldId: loginPasswordFieldId,
                      passWordController: passWordController,
                      screenWidth: screenWidth,
                    ),
                  ), 
                ],
              ),
              // SizedBox(height: isSmallScreen ? 100 : 127),    
            ],
          ),
        ),
      ),
    );
  }
}
