import 'package:material_ui/material_ui.dart';

class MyTextformfieldWidget extends StatelessWidget {
  const MyTextformfieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.errorText,
    required this.prefixIcon,
    this.suffixIcon,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final String errorText;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final bool isObscure;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: .only(left: 30, bottom: 8),
          child: Text(
            labelText,
            style: TextStyle(fontSize: 16, color: Color(0xFF3F6B45)),
          ),
        ),
        TextFormField(
          controller: controller,
          obscureText: isObscure,
          keyboardType: keyboardType,
          cursorColor: Color(0xFF3F6B45),
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xFFEDF3E3),
            hintText: hintText,
            hintStyle: TextStyle(color: Color(0xFF7A8F76)),
            prefixIcon: Icon(prefixIcon, color: Color(0xFF3F6B45)),
            suffixIcon: suffixIcon,
            contentPadding: .symmetric(vertical: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Color(0xFFB5C9AE)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.red),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty){
              return errorText;
            }
            return null;
          },
        ),
      ],
    );
  }
}
