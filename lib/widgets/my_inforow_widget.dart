import 'package:material_ui/material_ui.dart';

class MyInforowWidget extends StatelessWidget {
  const MyInforowWidget({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: .symmetric(horizontal: 20, vertical: 20),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
