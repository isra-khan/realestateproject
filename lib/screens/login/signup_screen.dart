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
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool? isRememeber = false;
  bool? isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.secondaryColor,
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextfield(
              prefixIcon: Icon(Icons.person),
              controller: emailController,
            ),
            SizedBox(height: 20),
            CustomTextfield(
              prefixIcon: Icon(Icons.email),
              controller: emailController,
            ),
            SizedBox(height: 20),
            CustomTextfield(
              prefixIcon: Icon(Icons.password),
              isVisible: isVisible,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isVisible = isVisible!;
                  });
                },
                icon: Icon(
                  isVisible == true ? Icons.visibility : Icons.visibility_off,
                ),
              ),
              controller: passwordController,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: isRememeber,
                  fillColor: MaterialStateProperty.resolveWith<Color>((
                    Set<MaterialState> states,
                  ) {
                    if (states.contains(MaterialState.selected)) {
                      return ColorConstraint
                          .blueColor; // Fill color when checked
                    }
                    return Colors.transparent; // No fill when unchecked
                  }),
                  side: BorderSide(
                    color: ColorConstraint.blueColor,
                    width: 2,
                  ), // This controls the unselected border
                  checkColor:
                      ColorConstraint.secondaryColor, // Color of the checkmark
                  onChanged: (value) {
                    setState(() {
                      isRememeber = value!;
                    });
                  },
                ),

                Text("Remember Me"),
              ],
            ),
            CustomButton(buttonText: 'Sign In', onPressed: () {}),
            SizedBox(height: 20),
            Text(
              "Forget the Password? ",
              style: TextStyle(color: ColorConstraint.blueColor),
            ),
            SizedBox(height: 20),
            Text(
              "or continue with",
              style: TextStyle(color: ColorConstraint.greyTextColor),
            ),
            SizedBox(height: 20),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomSocialContainer(socialIcon: Icon(Icons.facebook)),
                  CustomSocialContainer(socialIcon: Icon(Icons.apple)),
                  CustomSocialContainer(socialIcon: Icon(Icons.facebook)),
                ],
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, Routes.login);
              },
              child: Align(
                alignment: AlignmentGeometry.center,
                child: RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(
                      color: ColorConstraint.greyTextColor,
                    ), // Base style
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(
                          color:
                              ColorConstraint.blueColor, // Make "Signup" blue
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
