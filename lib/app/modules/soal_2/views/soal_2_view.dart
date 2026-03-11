import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/soal_2_controller.dart';

class Soal2View extends GetView<Soal2Controller> {
  const Soal2View({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal2View'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              DenseRankingPage(),
              // Center(
              //   child: ElevatedButton(
              //     onPressed: () => controller.rankingTrigger(),
              //     child: Text("Trigger Button"),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class DenseRankingPage extends StatefulWidget {
  const DenseRankingPage({super.key});

  @override
  State<DenseRankingPage> createState() => _DenseRankingPageState();
}

class _DenseRankingPageState extends State<DenseRankingPage> {
  final TextEditingController leaderboardController = TextEditingController();
  final TextEditingController playerController = TextEditingController();

  String result = "";

  List<int> denseRanking(List<int> ranked, List<int> player) {
    List<int> uniqueScores = ranked.toSet().toList();
    uniqueScores.sort((b, a) => a.compareTo(b));

    List<int> ranks = [];

    for (int score in player) {
      int rank = 1;

      for (int s in uniqueScores) {
        if (score < s) {
          rank++;
        } else {
          break;
        }
      }

      ranks.add(rank);
    }

    return ranks;
  }

  void calculateRanking() {
    List<int> ranked =
        leaderboardController.text.split(" ").map(int.parse).toList();

    List<int> player = playerController.text.split(" ").map(int.parse).toList();

    List<int> ranking = denseRanking(ranked, player);

    setState(() {
      result = ranking.join(" ");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Leaderboard Scores"),
        const SizedBox(height: 8),

        TextField(
          controller: leaderboardController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Contoh: 100 100 50 40 40 20 10",
          ),
        ),

        const SizedBox(height: 20),

        const Text("Skor GITS"),
        const SizedBox(height: 8),

        TextField(
          controller: playerController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Contoh: 5 25 50 120",
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: calculateRanking,
            child: const Text("Hitung Ranking"),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Output: $result",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
