import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FlashcardScreen(),
    );
  }
}

class Kanji {
  final String kanji;
  final String arti;
  final List<String> onyomi;
  final List<String> kunyomi;
  final String level;

  Kanji({
    required this.kanji,
    required this.arti,
    required this.onyomi,
    required this.kunyomi,
    required this.level,
  });

  factory Kanji.fromJson(Map<String, dynamic> json) {
    return Kanji(
      kanji: json['kanji'],
      arti: json['arti'],
      onyomi: List<String>.from(json['onyomi']),
      kunyomi: List<String>.from(json['kunyomi']),
      level: json['level'],
    );
  }
}

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  List<Kanji> kanjiList = [];
  int index = 0;

  @override
  void initState() {
    super.initState();
    loadKanji();
  }

  Future<void> loadKanji() async {
    final String jsonString =
    await rootBundle.loadString('assets/data/kanji.json');
    final List<dynamic> jsonData = json.decode(jsonString);

    setState(() {
      kanjiList = jsonData.map((e) => Kanji.fromJson(e)).toList();
    });
  }

  void next() {
    if (index < kanjiList.length - 1) {
      setState(() => index++);
    }
  }

  void prev() {
    if (index > 0) {
      setState(() => index--);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kanjiList.isEmpty) {
      return const Scaffold(
        backgroundColor: Color(0xFFCFEAF3),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final data = kanjiList[index];

    return Scaffold(
      backgroundColor: const Color(0xFFCFEAF3),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// ===== SCREEN =====
            Container(
              width: 260,
              height: 350,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFA4D007),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: Colors.black, width: 5),
                boxShadow: const [
                  BoxShadow(color: Colors.black, offset: Offset(0, 20))
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    data.kanji,
                    style: const TextStyle(
                      fontFamily: 'Pixel',
                      fontSize: 80,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "----------------",
                    style: TextStyle(fontFamily: 'Pixel', fontSize: 12),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data.arti,
                    style: const TextStyle(fontFamily: 'Pixel', fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "on : ${data.onyomi.join(', ')}",
                      style: const TextStyle(fontFamily: 'Pixel', fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "kun : ${data.kunyomi.join(', ')}",
                      style: const TextStyle(fontFamily: 'Pixel', fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// ===== TITLE =====
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Flashcard",
                    style: TextStyle(fontFamily: 'Pixel', fontSize: 24),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "by Firyal",
                    style: TextStyle(fontFamily: 'Pixel', fontSize: 8),
                  ),
                ],
              ),
            ),



            /// ===== BOTTOM AREA (SPEAKER + BUTTON) =====
            Container(
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                children: [
                  /// ===== LEFT : SPEAKER =====
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            4,
                                (index) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Container(
                                width: 9,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// ===== RIGHT : GAMEBOY BUTTON =====
                  Expanded(
                    flex: 3,
                    child: SizedBox(
                      height: 130,
                      child: Stack(
                        children: [
                          Positioned(
                            right: 0,
                            top: 30,
                            child: Transform.rotate(
                              angle: -0.30,
                              child: Container(
                                width: 170,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3A3F5C),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            right: 100,
                            top: 50,
                            child: GestureDetector(
                              onTap: prev,
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFE35B4F),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.arrow_back, color: Colors.white),
                              ),
                            ),
                          ),

                          Positioned(
                            right: 10,
                            top: 23,
                            child: GestureDetector(
                              onTap: next,
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFCC3B3B),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.arrow_forward, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
