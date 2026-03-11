import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/soal_3_controller.dart';

class Soal3View extends GetView<Soal3Controller> {
  const Soal3View({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal3View'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [HighestPalindromePage()]),
        ),
      ),
    );
  }
}

class HighestPalindromePage extends StatefulWidget {
  const HighestPalindromePage({super.key});

  @override
  State<HighestPalindromePage> createState() => _HighestPalindromePageState();
}

class _HighestPalindromePageState extends State<HighestPalindromePage> {
  final TextEditingController stringController = TextEditingController();
  final TextEditingController kController = TextEditingController();

  String result = "";

  String highestPalindrome(String s, int k) {
    List<String> arr = s.split("");

    bool success = makePalindrome(arr, 0, arr.length - 1, k);

    if (!success) return "-1";

    maximizePalindrome(arr, 0, arr.length - 1, k);

    return arr.join();
  }

  bool makePalindrome(List<String> arr, int left, int right, int k) {
    if (left >= right) return true;

    if (arr[left] != arr[right]) {
      if (k <= 0) return false;

      if (arr[left].compareTo(arr[right]) > 0) {
        arr[right] = arr[left];
      } else {
        arr[left] = arr[right];
      }

      return makePalindrome(arr, left + 1, right - 1, k - 1);
    }

    return makePalindrome(arr, left + 1, right - 1, k);
  }

  void maximizePalindrome(List<String> arr, int left, int right, int k) {
    if (left > right || k <= 0) return;

    if (arr[left] != "9") {
      if (left == right && k >= 1) {
        arr[left] = "9";
        return;
      }

      if (k >= 2) {
        arr[left] = "9";
        arr[right] = "9";
        maximizePalindrome(arr, left + 1, right - 1, k - 2);
        return;
      }
    }

    maximizePalindrome(arr, left + 1, right - 1, k);
  }

  void calculate() {
    String s = stringController.text;
    int k = int.tryParse(kController.text) ?? 0;

    String res = highestPalindrome(s, k);

    setState(() {
      result = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Input String Angka"),
        const SizedBox(height: 8),

        TextField(
          controller: stringController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Contoh: 3943",
          ),
        ),

        const SizedBox(height: 20),

        const Text("Jumlah Replacement (k)"),
        const SizedBox(height: 8),

        TextField(
          controller: kController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Contoh: 1",
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: calculate,
            child: const Text("Hitung Highest Palindrome"),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Output: $result",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
