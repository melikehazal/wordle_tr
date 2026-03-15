import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> guesses = [];
  String currentGuess = "";
  int maxGuesses = 6;
  String answer = "ELMA";
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  Color getColor(int row, int col) {
    if (row >= guesses.length) return Colors.transparent;

    String letter = guesses[row][col];

    if (answer[col] == letter) return Colors.green;
    if (answer.contains(letter)) return Colors.yellow;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => focusNode.requestFocus(),
      child: Scaffold(
        appBar: AppBar(title: Text("Wordle TR")),
        body: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: answer.length,
                ),
                itemCount: maxGuesses * answer.length,
                itemBuilder: (context, index) {
                  int row = index ~/ answer.length;
                  int col = index % answer.length;
                  String letter = "";
                  if (row < guesses.length) {
                    letter = guesses[row][col];
                  }

                  return Container(
                    margin: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      color: getColor(row, col),
                    ),
                    child: Center(child: Text(letter)),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                textCapitalization: TextCapitalization.characters,
                maxLength: answer.length,
                controller: controller,
                autofocus: true,
                focusNode: focusNode,
                onChanged: (value) {
                  setState(() {
                    currentGuess = value;
                  });
                },
                onSubmitted: (value) {
                  if (value.length == answer.length) {
                    setState(() {
                      guesses.add(value.toUpperCase());
                      if (value.toUpperCase() == answer) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Tebrikler! 🎉"),
                            content: Text("Kelimeyi buldun."),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Tamam"),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  setState(() {
                                    guesses = [];
                                    currentGuess = "";
                                    controller.clear();
                                  });
                                },
                                child: Text("Yeniden Oyna"),
                              ),
                            ],
                          ),
                        );
                      }
                      if (guesses.length == maxGuesses) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Kaybettin "),
                            content: Text("Kelimeyi bulamadın."),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),

                                child: Text("Tamam"),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  setState(() {
                                    guesses = [];
                                    currentGuess = "";
                                    controller.clear();
                                  });
                                },
                                child: Text("Yeniden Oyna"),
                              ),
                            ],
                          ),
                        );
                      }
                      currentGuess = "";
                      controller.clear();
                    });
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const GameScreen());
  }
}
