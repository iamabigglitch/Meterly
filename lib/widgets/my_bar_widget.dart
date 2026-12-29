import 'package:material_ui/material_ui.dart';

class MyBarWidget extends StatelessWidget {
  const MyBarWidget({
    super.key,
    required this.height,
    this.color = const Color(0xFFADC9A8),
  });

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    //expanded so all bars share the row width equally
    return Expanded(
        child: Container(
          height: height,
          margin: .symmetric(horizontal: 2.5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
    );
  }
}
