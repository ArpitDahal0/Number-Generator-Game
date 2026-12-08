import 'package:material_ui/material_ui.dart';

class ScoreBoard extends StatelessWidget {
  const ScoreBoard({super.key, required this.correct, required this.incorrect});

  final int correct;
  final int incorrect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('Correct: $correct'),
            Text('Incorrect: $incorrect'),
          ],
        ),
      ],
    );
  }
}
