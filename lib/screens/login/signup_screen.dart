import 'package:flutter/material.dart';
import 'package:realestateproject/routes/routes.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/widgets/custom_button.dart';
import 'package:realestateproject/widgets/custom_social_container.dart';
import 'package:realestateproject/widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool? isRemember = false;
  bool? isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.secondaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNameField(),
            const SizedBox(height: 20),
            _buildEmailField(),
            const SizedBox(height: 20),
            _buildPasswordField(),
            _buildRememberMeCheckbox(),
            _buildSignupButton(),
            const SizedBox(height: 20),
            _buildForgotPasswordText(),
            const SizedBox(height: 20),
            _buildOrContinueText(),
            const SizedBox(height: 20),
            _buildSocialButtons(),
            const Spacer(),
            _buildLoginRedirect(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ---------------- Widget Methods ---------------- //

  Widget _buildNameField() {
    return CustomTextfield(
      prefixIcon: Icon(Icons.person),
      controller: nameController,
    );
  }

  Widget _buildEmailField() {
    return CustomTextfield(
      prefixIcon: Icon(Icons.email),
      controller: emailController,
    );
  }

  Widget _buildPasswordField() {
    return CustomTextfield(
      prefixIcon: Icon(Icons.password),
      isVisible: isVisible,
      controller: passwordController,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            isVisible = !isVisible!;
          });
        },
        icon: Icon(isVisible == true ? Icons.visibility : Icons.visibility_off),
      ),
    );
  }

  Widget _buildRememberMeCheckbox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          value: isRemember,
          fillColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.selected)) {
              return ColorConstraint.blueColor;
            }
            return Colors.transparent;
          }),
          side: BorderSide(color: ColorConstraint.blueColor, width: 2),
          checkColor: ColorConstraint.secondaryColor,
          onChanged: (value) {
            setState(() {
              isRemember = value!;
            });
          },
        ),
        Text("Remember Me"),
      ],
    );
  }

  Widget _buildSignupButton() {
    return CustomButton(
      buttonText: 'Sign Up',
      onPressed: () {
        // Handle signup logic here
      },
    );
  }

  Widget _buildForgotPasswordText() {
    return Text(
      "Forget the Password?",
      style: TextStyle(color: ColorConstraint.blueColor),
    );
  }

  Widget _buildOrContinueText() {
    return Text(
      "or continue with",
      style: TextStyle(color: ColorConstraint.greyTextColor),
    );
  }

  Widget _buildSocialButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomSocialContainer(socialIcon: Icon(Icons.facebook)),
          CustomSocialContainer(socialIcon: Icon(Icons.apple)),
          CustomSocialContainer(socialIcon: Icon(Icons.facebook)),
        ],
      ),
    );
  }

  Widget _buildLoginRedirect() {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, Routes.login);
      },
      child: Align(
        alignment: Alignment.center,
        child: RichText(
          text: TextSpan(
            text: "Already have an account? ",
            style: TextStyle(color: ColorConstraint.greyTextColor),
            children: [
              TextSpan(
                text: 'Login',
                style: TextStyle(
                  color: ColorConstraint.blueColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
