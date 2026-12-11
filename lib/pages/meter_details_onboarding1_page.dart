import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/reading_details_onboarding2_page.dart';
import 'package:meterly/widgets/my_dropdown_widget.dart';
import 'package:meterly/widgets/my_textformfield_widget.dart';

class OnboardingPage1 extends StatefulWidget {
  const OnboardingPage1({super.key});

  @override
  State<OnboardingPage1> createState() => _OnboardingPage1State();
}

class _OnboardingPage1State extends State<OnboardingPage1> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();

  //replace with real provider
  final List<String> _providers = ["Provider 1", "Provider 2", "Provider 3"];
  final List<String> _days = List.generate(31, (i) => "${i + 1}");

  String? _provider;
  String? _billingDay;
  bool _isResidential = true;

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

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
                      color: Colors.grey[400],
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
                    "Step 1 of 3",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Add your first meter",
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Tell us about your electricity meter si we can track your readings and estimate your bills.",
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: "serif",
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 20),
                        MyTextformfieldWidget(
                          controller: _nameController,
                          labelText: "Meter Name",
                          hintText: "eg Home - Main Meter",
                          errorText: "Please enter a meter name",
                          prefixIcon: Icons.remove_circle_outline,
                        ),
                        SizedBox(height: 16),
                        MyTextformfieldWidget(
                          controller: _numberController,
                          labelText: "Meter Number",
                          hintText: "Enter the number on your meter",
                          errorText: "Please enter your meter number",
                          prefixIcon: Icons.tag,
                          keyboardType: TextInputType.number,
                        ),
                        SizedBox(height: 16),
                        MyDropdownWidget(
                          labelText: "Electricity Provider",
                          hintText: "Select your provider",
                          errorText: "Please select a provider",
                          prefixIcon: Icons.bolt_outlined,
                          items: _providers,
                          onChanged: (value) {
                            _provider = value;
                          },
                        ),
                        SizedBox(height: 16),
                        Padding(
                          padding: .only(left: 30, bottom: 8),
                          child: Text(
                            "Tariff Type",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.green[100],
                            ),
                          ),
                        ),
                        Container(
                          padding: .all(5),
                          decoration: BoxDecoration(
                            color: Color(0xFFCBD5C5),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isResidential = true;
                                    });
                                  },
                                  child: Container(
                                    height: 50,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _isResidential
                                          ? Colors.white
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      "Residential",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: _isResidential
                                            ? Colors.black
                                            : Color(0xFF3F6B45),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isResidential = false;
                                    });
                                  },
                                  child: Container(
                                    height: 50,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _isResidential
                                          ? Colors.transparent
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      "Commercial",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: _isResidential
                                            ? Color(0xFF3F6B45)
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        MyDropdownWidget(
                          labelText: "Billing Day",
                          hintText: "Day of the month your bill is issued",
                          errorText: "Please select a billing day",
                          prefixIcon: Icons.calendar_today_outlined,
                          items: _days,
                          onChanged: (value) {
                            _billingDay = value;
                          },
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      //todo: go to onboarding page 2
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const OnboardingPage2(),
                        ),
                      );
                    }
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
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
