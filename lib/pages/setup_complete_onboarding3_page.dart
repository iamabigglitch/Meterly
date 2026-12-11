import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/dashboard_page.dart';
import 'package:meterly/widgets/my_inforow_widget.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF4F7F0),
          image: DecorationImage(
            image: AssetImage("assets/images/meterly_bottom_illustration.png"),
            alignment: .bottomCenter,
            fit: BoxFit.fitWidth,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: .symmetric(horizontal: 24),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.arrow_back_ios_new, size: 18),
                      ),
                    ),
                    Spacer(),
                    Container(
                      height: 6,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFF5A7D44),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(width: 6),
                    Container(
                      height: 6,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFF5A7D44),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(width: 6),
                    Container(
                      height: 6,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFF5A7D44),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      "Step 3 of 3",
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 40),

                        //check icon with soft rings
                        Container(
                          padding: .all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFE6EDE0),
                          ),
                          child: Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF5A7D44),
                            ),
                            child: Icon(
                              Icons.check,
                              size: 50,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 30),

                        Text(
                          "You're all set!",
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Your meter is ready. Start tracking your usgae and bills.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 30),

                        //summary card
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Column(
                            children: [
                              MyInforowWidget(
                                label: "Meter",
                                value: "Home - Main Meter",
                              ),
                              Divider(height: 1),
                              MyInforowWidget(
                                label: "Meter No",
                                value: "0048 215 337",
                              ),
                              Divider(height: 1),
                              MyInforowWidget(
                                label: "Tariff",
                                value: "Residential",
                              ),
                              Divider(height: 1),
                              MyInforowWidget(
                                label: "Billing Day",
                                value: "Every 15th",
                              ),
                              Divider(height: 1),
                              MyInforowWidget(
                                label: "Starting reading",
                                value: "01284.6 kWh",
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30),

                        //go to home button
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {

                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const DashboardPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF5A7D44),
                              foregroundColor: Colors.white,
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              "Go to Home",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
