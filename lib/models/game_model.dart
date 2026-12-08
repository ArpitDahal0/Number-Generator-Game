import 'dart:math';

class GameModel {
  final Random random = Random();
  final Set<int> usedNumbers = {};

  int leftNumber = 0;
  int rightNumber = 0;

  void startNewGame() {
    usedNumbers.clear();
    generateNumbers();
  }

  void generateNumbers() {
    do {
      leftNumber = random.nextInt(100) + 1;
    } while (usedNumbers.contains(leftNumber));
    usedNumbers.add(leftNumber);

    do {
      rightNumber = random.nextInt(100) + 1;
    } while (usedNumbers.contains(rightNumber));
    usedNumbers.add(rightNumber);
  }

  bool isCorrectChoice(int chosenNumber) {
    if (leftNumber > rightNumber) {
      return chosenNumber == leftNumber;
    } else {
      return chosenNumber == rightNumber;
    }
  }
}
