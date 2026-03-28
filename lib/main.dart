import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NagmatyWidget());
}

class NagmatyWidget extends StatelessWidget {
  const NagmatyWidget({super.key});
  void myPlaySound(int soundNumber) {
    final player = AudioPlayer();
    player.play(AssetSource('music-$soundNumber.wav'));
  }

  // @dev: new widget for short the code
  Expanded myButtons({
    required int musicNumber,
    required Color buttonColor,
    required String soundname,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 116, 237, 126),
          ),
          onPressed: () async {
            myPlaySound(musicNumber);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 30.0),
            child: Row(
              children: [
                Icon(Icons.music_note, color: buttonColor),
                SizedBox.fromSize(size: Size(20.0, 0)),
                Text(
                  soundname,
                  style: TextStyle(color: buttonColor, fontSize: 25.0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 237, 254, 127),
        appBar: AppBar(
          title: Text("نغمات الهاتف", style: TextStyle(fontSize: 25.0)),
          backgroundColor: const Color.fromARGB(255, 220, 248, 35),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            myButtons(
              musicNumber: 1,
              buttonColor: Colors.red,
              soundname: "Sumsung Galaxy",
            ),
            myButtons(
              musicNumber: 2,
              buttonColor: const Color.fromARGB(255, 30, 28, 81),
              soundname: "Sumsung Note",
            ),
            myButtons(
              musicNumber: 3,
              buttonColor: const Color.fromARGB(255, 103, 95, 21),
              soundname: "Nokia",
            ),
            myButtons(
              musicNumber: 4,
              buttonColor: const Color.fromARGB(255, 102, 3, 250),
              soundname: "Iphone 11",
            ),
            myButtons(
              musicNumber: 5,
              buttonColor: const Color.fromARGB(255, 146, 111, 6),
              soundname: "WhtsApp",
            ),
            myButtons(
              musicNumber: 6,
              buttonColor: const Color.fromARGB(255, 123, 23, 70),
              soundname: "Samssung S7",
            ),
            myButtons(
              musicNumber: 7,
              buttonColor: const Color.fromARGB(255, 5, 101, 64),
              soundname: "Iphone 6",
            ),
          ],
        ),
      ),
    );
  }
}
