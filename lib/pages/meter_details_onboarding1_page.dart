import 'package:material_ui/material_ui.dart';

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
  void dispose(){
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD1E3C4),
      body: SafeArea(child:
      Padding(
        padding: .symmetric(horizontal: 24),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new, size: 20),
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
                SizedBox(width: 12),
                Text("Step 1 of 3",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text("Add your first meter",
                    style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text("Tell us about ")
                  ],
                ),
              ),
            ))
          ],
        ),
      )),
    )
  }
}
