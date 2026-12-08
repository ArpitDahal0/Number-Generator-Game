import 'package:material_ui/material_ui.dart';

import 'pages/game_page.dart';

void main() {
  runApp(const NumberGeneratorApp());
}

class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Generator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GamePage(),
    );
  }
}
