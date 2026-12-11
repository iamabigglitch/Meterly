import 'package:material_ui/material_ui.dart';

class MyDigitboxWidget extends StatelessWidget {
  const MyDigitboxWidget({
    super.key,
    required this.digit,
    this.isDecimal = false,
  });

  final String digit;
  final bool isDecimal;

  @override
  Widget build(BuildContext context) {
    //expanded so the 6 boxes share the row width equally
    return Expanded(
        child: Container(
          height: 80,
          margin: .symmetric(horizontal: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isDecimal ? Color(0xFFBFE0BE) : Color(0xFFF3F6EE),
            borderRadius: BorderRadius.circular(15),
            border: isDecimal ? Border.all(color: Color(0xFFA8C8A5)) : null,
          ),
          child: Text(
            digit,
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: isDecimal ? Color(0xFF1B3D26) : Colors.black),
          ),
        ),
    );
  }
}
