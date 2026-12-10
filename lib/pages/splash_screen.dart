import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String digits = "012846";

    return Scaffold(
        backgroundColor: Color(0xFFE9F4E5),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFFE9F4E5),
            image: DecorationImage(
              image: AssetImage(
                  "assets/images/meterly_bottom_illustration.png"),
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
                child: Image.asset("assets/image/meterly_logo.png"),
              ),
              SizedBox(height: 30),
              Text("Meterly",
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B3D20),
                ),
              ),
              Text("Manage. Monitor. Meterly.",
                style: TextStyle(fontSize: 20, color: Color(0xFF3F7D50)),
              ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: .center,
                children: [
                  for (int i = 0; i < digits.length; i++)
                    Container(
                      width: 40,
                      height: 48,
                      margin: .symmetric(horizontal: 4),
                      alignment: .center,
                      decoration: BoxDecoration(
                        color: i == 0 ? Color(0xFF1B5E37) : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.green[100]!),
                      ),
                      child: Text(
                        digits[i],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: i == 0 ? Colors.white : Color(0xFF1B5E37),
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
        )
    );
  }
}

