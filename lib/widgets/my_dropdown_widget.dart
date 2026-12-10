import 'package:material_ui/material_ui.dart';

class MyDropdownWidget extends StatelessWidget {
  const MyDropdownWidget({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.errorText,
    required this.prefixIcon,
    required this.items,
    required this.onChanged,
  });

  final String labelText;
  final String hintText;
  final String errorText;
  final IconData prefixIcon;
  final List<String> items;
  final ValueChanged<String?> onChanged;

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
        DropdownButtonFormField<String>(
          isExpanded: true,
          hint: Text(hintText),
          items: items
              .map((item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  ))
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xFFEDF3E3),
            prefixIcon: Icon(prefixIcon, color: Color(0xFF7A8F76)),
            contentPadding: .symmetric(vertical: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Color(0xFFB5C9AE)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Color(0xFFB5C9AE)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.red),
            ),
          ),
          validator: (value) {
            if(value == null){
              return errorText;
            }
            return null;
          },
        )
      ],
    );
  }
}
