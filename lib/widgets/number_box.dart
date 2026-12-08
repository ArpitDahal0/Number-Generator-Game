import 'package:material_ui/material_ui.dart';

class NumberBox extends StatelessWidget {
  const NumberBox({
    super.key,
    required this.number,
    required this.onTap,
    this.selected = false,
    this.wasCorrect,
  });

  final int number;
  final VoidCallback? onTap;
  final bool selected;
  final bool? wasCorrect;

  @override
  Widget build(BuildContext context) {
    Color borderColor = Colors.blue;
    if (selected) {
      if (wasCorrect == true) {
        borderColor = Colors.green;
      } else {
        borderColor = Colors.red;
      }
    }

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: 2),
          ),
          alignment: Alignment.center,
          child: Text(
            number == 0 ? '--' : '$number',
            style: const TextStyle(fontSize: 40),
          ),
        ),
      ),
    );
  }
}
