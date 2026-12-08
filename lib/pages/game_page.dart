import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/game_model.dart';
import '../widgets/number_box.dart';
import '../widgets/score_board.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final GameModel game = GameModel();

  Timer? timer;
  int secondsLeft = 10;
  int round = 1;
  int correct = 0;
  int incorrect = 0;
  int? selectedNumber;
  bool? wasCorrect;
  bool gameStarted = false;
  bool gameFinished = false;
  bool waitingForNextRound = false;

  void startGame() {
    timer?.cancel();
    setState(() {
      game.startNewGame();
      secondsLeft = 10;
      round = 1;
      correct = 0;
      incorrect = 0;
      selectedNumber = null;
      wasCorrect = null;
      gameStarted = true;
      gameFinished = false;
      waitingForNextRound = false;
    });
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft <= 1) {
        finishRound(false);
      } else {
        setState(() {
          secondsLeft--;
        });
      }
    });
  }

  void chooseNumber(int chosenNumber) {
    if (!gameStarted || waitingForNextRound) {
      return;
    }

    bool correctAnswer = game.isCorrectChoice(chosenNumber);
    timer?.cancel();
    setState(() {
      selectedNumber = chosenNumber;
      wasCorrect = correctAnswer;
      waitingForNextRound = true;
    });
    timer = Timer(const Duration(milliseconds: 500), () {
      finishRound(correctAnswer);
    });
  }

  void finishRound(bool answerIsCorrect) {
    if (!gameStarted) {
      return;
    }

    timer?.cancel();
    setState(() {
      if (answerIsCorrect) {
        correct++;
      } else {
        incorrect++;
      }

      if (round == 10) {
        gameStarted = false;
        gameFinished = true;
      } else {
        round++;
        secondsLeft = 10;
        selectedNumber = null;
        wasCorrect = null;
        waitingForNextRound = false;
        game.generateNumbers();
      }
    });

    if (gameStarted) {
      startTimer();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: gameFinished
          ? buildFinalResult()
          : buildGame(),
    );
  }

  Widget buildGame() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Round $round/10'),
            const SizedBox(height: 10),
            Text('Time: $secondsLeft seconds'),
            const SizedBox(height: 20),
            Row(
              children: [
                NumberBox(
                  key: const ValueKey('leftNumber'),
                  number: game.leftNumber,
                  onTap: gameStarted && !waitingForNextRound
                      ? () => chooseNumber(game.leftNumber)
                      : null,
                  selected: selectedNumber == game.leftNumber,
                  wasCorrect: wasCorrect,
                ),
                NumberBox(
                  key: const ValueKey('rightNumber'),
                  number: game.rightNumber,
                  onTap: gameStarted && !waitingForNextRound
                      ? () => chooseNumber(game.rightNumber)
                      : null,
                  selected: selectedNumber == game.rightNumber,
                  wasCorrect: wasCorrect,
                ),
              ],
            ),
            const SizedBox(height: 20),
            ScoreBoard(correct: correct, incorrect: incorrect),
            const SizedBox(height: 20),
            if (gameStarted)
              const Text('Choose the greater number.')
            else
              ElevatedButton(
                onPressed: startGame,
                child: const Text('Start Game'),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildFinalResult() {
    String result = 'You Lose!';
    if (correct > incorrect) {
      result = 'You Win!';
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Final Score'),
        const SizedBox(height: 10),
        ScoreBoard(correct: correct, incorrect: incorrect),
        const SizedBox(height: 20),
        Text(result, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: startGame,
          child: const Text('Play Again'),
        ),
      ],
    );
  }
}
