import 'package:fleetgo_admin/presentation/providers/auth_provider.dart';
import 'package:fleetgo_admin/presentation/providers/simple_actions_provider.dart';
import 'package:fleetgo_admin/presentation/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginForm extends ConsumerWidget {
  const LoginForm({
    super.key,
    required this.isSmallScreen,
    required this.userNameController,
    required this.loginPasswordFieldId,
    required this.passWordController,
    required this.screenWidth,
    required this.formKey,
  });

  final bool isSmallScreen;
  final TextEditingController userNameController;
  final String loginPasswordFieldId;
  final TextEditingController passWordController;
  final double screenWidth;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fieldVisibility = ref.watch(passwordVisibilityProvider);

    final isVisible = fieldVisibility[loginPasswordFieldId] ?? false;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? 20 : 55,
        vertical: 45,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome!',
              style: TextStyle(
                color: TColors.headingTexts,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: isSmallScreen ? 20 : 30),
            Text(
              'Email or Mobile Number',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter Email or Mobile number';
                }
                return null;
              },
              controller: userNameController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(hintText: 'Email/Phone Number'),
              style: TextStyle(color: TColors.darkgGey),
            ),
            const SizedBox(height: 10),
            Text(
              'Password',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter your password';
                }
                return null;
              },
              obscureText: !isVisible,
              controller: passWordController,
              style: TextStyle(color: TColors.darkgGey),
              decoration: InputDecoration(
                hintText: 'Password',
                suffixIcon: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      ref.read(passwordVisibilityProvider.notifier).update((
                        state,
                      ) {
                        final newState = Map<String, bool>.from(state);
                        newState[loginPasswordFieldId] = !isVisible;
                        return newState;
                      });
                    },
                    child: Icon(
                      isVisible ? Icons.visibility : Icons.visibility_off,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 15),
            Center(
              child: SizedBox(
                width: screenWidth * 0.17,
                child: ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    final password = passWordController.value.text.trim();
                    final identifier = userNameController.value.text.trim();

                    if (identifier == 'fathima@gmail.com' &&
                        password == 'shem123') {
                      final firestoreRepo = ref.read(firestoreRepoProvider);

                      await firestoreRepo.adminLogin(identifier, password);

                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (ctx) => HomeScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          margin: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.15,
                            vertical: 15,
                          ),
                          backgroundColor: Colors.white,
                          content: Text(
                            'Enter valid credentials!',
                            style: TextStyle(color: TColors.headingTexts),
                          ),
                        ),
                      );
                    }
                  },
                  child: Text('Log In'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
