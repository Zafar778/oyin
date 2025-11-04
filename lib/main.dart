import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String?> topWord = List.filled(4, null);
  List<String> options = ["B", "A", "E", "R", "E", "E"];
  String correctWord = 'BEAR';

  int currentLevel = 0;
  final List<Map<String, dynamic>> levels = [
    {
      "images": ["assets/img.png", "assets/img_1.png"],
      "options": ["B", "A", "E", "R"],
      "correctWord": "BEAR",
      "hint": "a large & heavy animal",
    },
    {
      "images": ["assets/img_2.png", "assets/img.png"],
      "options": ["N", "P", "A", "T"],
      "correctWord": "PANT",
      "hint": "short & quick breaths",
    },
    {
      "images": ["assets/img_3.png", "assets/img_2.png"],
      "options": ["T", "R", "A", "E"],
      "correctWord": "TEAR",
      "hint": "a drop from a person's eye",
    },
    {
      "images": ["assets/img4.png", "assets/img_5.png"],
      "options": ["G", "E", "N", "U", "B"],
      "correctWord": "BEGUN",
      "hint": "start",
    },
    {
      "images": ["assets/images/brain.png", "assets/img_4.png"],
      "options": ["O", "E", "B", "R", "A", "W", "I", "N", "P"],
      "correctWord": "BRAINBOW",
      "hint": "a seven color arch",
    },
  ];

  void initLevel() {
    final current = levels[currentLevel];
    options = current['options'];
    correctWord = current['correctWord'];
    topWord = List.filled(correctWord.length, null);
  }

  void checkAnswer() {
    if (topWord.join() == correctWord) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("To'g'ri javob")));
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          currentLevel++;
          if (currentLevel >= levels.length) {
            currentLevel = 0; // yoki o‘yinni tugatish
          }
          initLevel();
        });
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Not'g'ri javob qayta urinib ko'ring")),
      );
      resetTopWord();
    }
  }

  void resetTopWord() {
    setState(() {
      topWord = List.filled(correctWord.length, null);
    });
  }

  @override
  void initState() {
    super.initState();
    initLevel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Level", style: TextStyle(color: Color(0xFF262EFF))),
                      Text(
                        "${currentLevel + 1}",
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(0xFF262EFF),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0xFFf0f1e6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/img_6.png",
                          width: 30,
                          height: 30,
                        ),
                        SizedBox(width: 15),
                        Text("1000"),
                        SizedBox(width: 15),
                      ],
                    ),
                  ),
                  Icon(Icons.menu, size: 40),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Rasm(image: levels[currentLevel]["images"][0]),
                  SizedBox(width: 10),
                  Rasm(image: levels[currentLevel]["images"][1]),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(4),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 5,
                          offset: Offset(5, 5),
                        ),
                      ],
                    ),
                    child: Text(
                      levels[currentLevel]["hint"],
                      style: TextStyle(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    height: 60,
                    alignment: Alignment.center,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 5,
                          offset: Offset(5, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(correctWord.length, (index) {
                        return DragTarget<String>(
                          onAccept: (letter) {
                            setState(() {
                              topWord[index] = letter;
                            });
                            if (!topWord.contains(null)) {
                              checkAnswer();
                            }
                          },
                          builder: (context, accepted, rejected) {
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              width: 30,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:
                                    topWord[index] != null
                                        ? Colors.green
                                        : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.black26),
                              ),
                              child: Text(
                                topWord[index] ?? '',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Wrap(
                runSpacing: 5,
                alignment: WrapAlignment.center,
                children:
                    options
                        .map(
                          (letter) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Draggable<String>(
                              data: letter,
                              feedback: harfBox(letter),
                              childWhenDragging: Opacity(
                                opacity: 0.4,
                                child: harfBox(letter),
                              ),
                              child: harfBox(letter),
                            ),
                          ),
                        )
                        .toList(),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget harfBox(String harf) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 2, offset: Offset(1, 1)),
        ],
      ),
      child: Text(
        harf,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

class Rasm extends StatelessWidget {
  final String image;

  const Rasm({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      width: 150,
      height: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey, width: 1),
        boxShadow: [
          BoxShadow(color: Colors.grey, blurRadius: 5, offset: Offset(3, 3)),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Image.asset(image),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.red,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Nuqta(),
                  SizedBox(width: 5),
                  Nuqta(),
                  SizedBox(width: 5),
                  Nuqta(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Nuqta extends StatelessWidget {
  const Nuqta({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3),
        boxShadow: [
          BoxShadow(color: Colors.grey, blurRadius: 2, offset: Offset(2, 2)),
        ],
      ),
    );
  }
}
