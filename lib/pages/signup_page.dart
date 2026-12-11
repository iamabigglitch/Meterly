import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/login_page.dart';
import 'package:meterly/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirm = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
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
                    "Create Account",
                    style: TextStyle(fontSize: 44, color: Colors.black),
                  ),
                ),
                Padding(
                  padding: .only(left: 8, bottom: 30),
                  child: Text(
                    "Signup to start monitoring your meters",
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ),
                MyTextformfieldWidget(
                  controller: _nameController,
                  labelText: "Full Name",
                  hintText: "Enter your full Name",
                  errorText: "Please enter your full name",
                  prefixIcon: Icons.account_circle_outlined,
                ),
                SizedBox(height: 16),
                MyTextformfieldWidget(
                  controller: _emailController,
                  labelText: "Email",
                  hintText: "Enter your email",
                  errorText: "Please enter your email",
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16),
                MyTextformfieldWidget(
                  controller: _passwordController,
                  labelText: "Password",
                  hintText: "Enter your password",
                  errorText: "Create a password",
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
                SizedBox(height: 16),
                MyTextformfieldWidget(
                  controller: _confirmController,
                  labelText: "Confirm Password",
                  hintText: "Re-enter your your password",
                  errorText: "Please re-enter your password",
                  prefixIcon: Icons.lock_outline,
                  isObscure: _hideConfirm,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _hideConfirm = !_hideConfirm;
                      });
                    },
                    icon: Icon(
                      _hideConfirm
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Color(0xFF7A8F76),
                    ),
                  ),
                ),
                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (_passwordController.text !=
                            _confirmController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Password do not match")),
                          );
                          return;
                        }
                        //signup logic
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      }
                    },
                    icon: Icon(Icons.how_to_reg),
                    label: Text("Sign Up", style: TextStyle(fontSize: 18)),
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
                      padding: EdgeInsets.symmetric(horizontal: 12),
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
                      "Signup with google",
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                      child: Text(
                        "Login",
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
