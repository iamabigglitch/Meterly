import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/meter_details_onboarding1_page.dart';
import 'package:meterly/pages/signup_page.dart';
import 'package:meterly/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD1E3C4),
      body: Center(
        child: SingleChildScrollView(
          padding: .symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: .only(left: 8),
                  child: Text(
                    "Welcome Back",
                    style: TextStyle(fontSize: 44, color: Colors.black),
                  ),
                ),
                Padding(
                  padding: .only(left: 8, bottom: 30),
                  child: Text(
                    "Please login to your account",
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ),
                MyTextformfieldWidget(
                  controller: _usernameController,
                  labelText: "Username",
                  hintText: "Enter your Username",
                  errorText: "Please enter your username",
                  prefixIcon: Icons.account_circle_outlined,
                ),
                SizedBox(height: 16),
                MyTextformfieldWidget(
                  controller: _passwordController,
                  labelText: "Password",
                  hintText: "Enter your Password",
                  errorText: "Please enter your password",
                  prefixIcon: Icons.lock_outline,
                  isObscure: _hidePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _hidePassword = !_hidePassword;
                      });
                    },
                    icon: Icon(
                      _hidePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Color(0xFF7A8F76),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(fontSize: 16, color: Color(0xFF3F6B45)),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                //login button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const OnboardingPage1(),
                          ),
                        );
                      }
                    },
                    icon: Icon(Icons.login),
                    label: Text("Login", style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF678D58),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey)),
                    Padding(
                      padding: .symmetric(horizontal: 12),
                      child: Text(
                        "or",
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Image.asset(
                      "assets/images/google-logo-removebg.png",
                      width: 24,
                      height: 24,
                    ),
                    label: Text(
                      "Login with Google",
                      style: TextStyle(fontSize: 18),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Color(0xFFF8FAF5),
                      foregroundColor: Colors.black,
                      side: BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),

                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const SignupPage()),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3F6B45),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
