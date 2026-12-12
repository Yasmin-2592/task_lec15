import 'package:flutter/material.dart';
import 'package:grocery_app/login_screen.dart';
import 'package:grocery_app/widgets/app_botton.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset("assets/welcome.png").image,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset("assets/Group (2).png"),
            SizedBox(height: 36.99),
            Center(
              child: Text(
                "Welcome \n to our store",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight(600),
                  color: Color(0xffFFFFFF),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 9),
            Text(
              "Ger your groceries in as fast as one hour",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xffFCFCFCB2),
              ),
            ),
            SizedBox(height: 30.88),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.5),
              child: AppBotton(
                text: "Get Started",
                color: Color(0xff53B175),
                textColor: Color(0xffFFF9FF),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
            ),

            SizedBox(height: 90.44),
          ],
        ),
      ),
    );
  }
}
