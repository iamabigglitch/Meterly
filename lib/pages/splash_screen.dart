import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/signup_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 7), () {
      if (!mounted) return;
      Navigator.of(context,).push(MaterialPageRoute(builder: (_) => const SignupPage()));
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFFE9F4E5),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFE9F4E5),
          image: DecorationImage(
            image: AssetImage("assets/images/meterly_bottom_illustration.png"),
            alignment: .bottomCenter,
            fit: BoxFit.fitWidth,
          ),
        ),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              height: 150,
              width: 150,
              padding: .all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Image.asset("assets/images/meterly_logo.png"),
            ),
            SizedBox(height: 30),
            Text(
              "Meterly",
              style: TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0B3D20),
              ),
            ),
            Text(
              "Manage. Monitor. Meterly.",
              style: TextStyle(fontSize: 20, color: Color(0xFF3F7D50)),
            ),
            SizedBox(height: 40),
            Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Color(0xFF1B5E37),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "0",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "1",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E37),
                          ),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "2",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E37),
                          ),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "8",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E37),
                          ),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "4",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E37),
                          ),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 48,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green[100]!),
                        ),
                        child: Text(
                          "6",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E37),
                          ),
                        ),
                      ),
                    ],
                  ),
            SizedBox(height: 20),
            Text(
              "GETTING THINGS READY",
              style: TextStyle(
                fontSize: 16,
                letterSpacing: 3,
                color: Color(0xFF3F7D50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
