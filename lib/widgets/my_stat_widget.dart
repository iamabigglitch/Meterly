import 'package:material_ui/material_ui.dart';

class MyStatWidget extends StatelessWidget {
  const MyStatWidget({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Padding(
          padding: .only(left: 12),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(label, style: TextStyle(fontSize: 13, color: Colors.white70),),
              SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 18, color: Colors.white),),
            ],
          ),
        ),
    );
  }
}
