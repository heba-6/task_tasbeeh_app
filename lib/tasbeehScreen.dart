import 'package:flutter/material.dart';

class TasbeehScreen extends StatefulWidget {
  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int count = 0;

  void increment() {
    setState(() {
      if (count < 100) {
        count++;
      } else {
        count = 1;
      }
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  List<String> tasbeehWords = [
    "سُبْحَانَ ٱللَّٰهِ",
    "ٱلْحَمْدُ لِلَّٰهِ",
    "ٱللَّٰهُ أَكْبَر",
  ];
  String currentWord = "سُبْحَانَ ٱللَّٰهِ";

  void changeWord() {
    setState(() {
      int currentIndex = tasbeehWords.indexOf(currentWord);
      currentWord = tasbeehWords[(currentIndex + 1) % tasbeehWords.length];
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 253, 248, 223),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        title: Text(
          "Tasbeeh",
          style: TextStyle(
            color: Color(0xFF115E59),
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Icon(Icons.menu, color: Color(0xFF0D9488)),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: changeWord,
            child: Image.asset("assets/icons/Icon_margin.png"),
          ),
          Text(
            currentWord,
            style: TextStyle(
              fontSize: 45,
              color: Color(0xFF134E4A),
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 40),

          Container(
            height: 178,
            width: 277,
            padding: EdgeInsets.symmetric(vertical: 30),
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                "$count / 100",
                style: TextStyle(
                  fontSize: 45,
                  color: Color(0xff0F766E),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(height: 60),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 96,
                  width: 96,
                  child: FloatingActionButton(
                    backgroundColor: Color(0xFF0D9488),
                    shape: const CircleBorder(),
                    onPressed: increment,
                    child: Icon(Icons.add, color: Color(0xFFFFFFFF), size: 48),
                  ),
                ),
                SizedBox(
                  height: 96,
                  width: 96,
                  child: FloatingActionButton(
                    backgroundColor: Color(0xFF0D9488),
                    shape: const CircleBorder(),
                    onPressed: reset,
                    child: Icon(Icons.sync, color: Color(0xFFFFFFFF), size: 48),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
