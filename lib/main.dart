// Tugas Pertemuan 4-5
import 'package:flutter/material.dart';
import 'package:flutter_application_1/chip_widget.dart';
import 'package:flutter_application_1/header_widget.dart';
import 'package:flutter_application_1/quest_widget.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Map<String, String>> questList = [
    {"title": "Kalahkan 3 Hama", "reward": "20 MBG"},
    {"title": "Panen 5 Tanaman", "reward": "30 MBG"},
    {"title": "Siram Tanaman", "reward": "10 MBG"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Adventure Time"),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderWidget(
              name: "Raja Kegelapan",
              role: "Pembasmi Hama",
              level: 666,
            ),

            const SizedBox(height: 8),

            Row(
              children: const [
                ChipWidget(
                  icon: Icons.favorite,
                  label: "HP",
                  value: 666,
                  backgroundColor: Colors.red,
                  borderColor: Colors.red,
                ),
                SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.shield,
                  label: "DEF",
                  value: 666,
                  backgroundColor: Colors.blue,
                  borderColor: Colors.blueAccent,
                ),
                SizedBox(width: 8),
                ChipWidget(
                  icon: Icons.king_bed,
                  label: "DMG",
                  value: 666,
                  backgroundColor: Colors.yellow,
                  borderColor: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 8),

            const Text(
              "Today's Quests",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),

            const SizedBox(height: 8),

            Column(
              children: questList.map((quest) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: QuestWidget(
                    title: quest["title"]!,
                    reward: quest["reward"]!,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
