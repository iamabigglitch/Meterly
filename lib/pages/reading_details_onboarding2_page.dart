import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/setup_complete_onboarding3_page.dart';
import 'package:meterly/widgets/my_digitbox_widget.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD1E3C4),
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                  Spacer(),
                  Container(
                    height: 6,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Color(0xFF3F6B45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(width: 6),
                  Container(
                    height: 6,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Color(0xFF3F6B45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(width: 6),
                  Container(
                    height: 6,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Step 2 of 3",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Add your starting reading",
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "This is the number shown on your meter today. It becomes the baseline for tracking your usage.",
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: "serif",
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 40),

                      //meter digits
                      Row(
                        children: [
                          MyDigitboxWidget(digit: "0"),
                          MyDigitboxWidget(digit: "1"),
                          MyDigitboxWidget(digit: "2"),
                          MyDigitboxWidget(digit: "8"),
                          MyDigitboxWidget(digit: "4"),
                          MyDigitboxWidget(digit: "6", isDecimal: true),
                        ],
                      ),
                      SizedBox(height: 16),
                      Center(
                        child: Text(
                          "KWH .LAST BOX IS THE DECIMAL",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            fontFamily: "serif",
                            letterSpacing: 1.5,
                            color: Color(0xFF6B8A6B),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),

                      //scan button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            //todo: open camera
                          },
                          icon: Icon(Icons.camera_alt),
                          label: Text(
                            "Scan meter with camera",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF678D58),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      //manual button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: OutlinedButton(
                          onPressed: () {
                            //todo: enter digits manually
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Color(0xFF3F6B45),
                            side: BorderSide(color: Color(0xFF3F6B45)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Enter digits manually",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      //info box
                      Container(
                        padding: .all(16),
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F0E3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          crossAxisAlignment: .start,
                          children: [
                            Icon(Icons.info_outline, color: Color(0xFF6B8A6B)),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Take a clear, straight-on photo of the digit window. You can review the detected number before saving.",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "serif",
                                  color: Color(0xFF5A6B5A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      //continue button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const OnboardingPage3(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF678D58),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Continue",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
