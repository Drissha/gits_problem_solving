import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/soal_1_controller.dart';

class Soal1View extends GetView<Soal1Controller> {
  const Soal1View({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Soal 1'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Column(children: [SequencePage()]),
    );
  }
}

class SequencePage extends StatefulWidget {
  const SequencePage({super.key});

  @override
  State<SequencePage> createState() => _SequencePageState();
}

class _SequencePageState extends State<SequencePage> {
  final TextEditingController controller = TextEditingController();
  String result = "";

  List<int> generateSequence(int n) {
    List<int> seq = [];

    for (int i = 0; i < n; i++) {
      int value = ((i * (i + 1)) ~/ 2) + 1;
      seq.add(value);
    }

    return seq;
  }

  void calculate() {
    int n = int.tryParse(controller.text) ?? 0;

    if (n <= 0) {
      setState(() {
        result = "Input harus lebih dari 0";
      });
      return;
    }

    List<int> seq = generateSequence(n);

    setState(() {
      result = seq.join("-");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Masukkan jumlah angka",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: calculate, child: const Text("Generate")),
          const SizedBox(height: 20),
          Text("Output: $result", style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
