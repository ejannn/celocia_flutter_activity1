import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),
      appBar: AppBar(
        title: const Text("CALIX"),
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.person),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            _calorieCard(),
            const SizedBox(height: 20),
            _addFoodButton(),
            const SizedBox(height: 20),
            _todayPick(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {},
        child: const Icon(Icons.keyboard_arrow_up),
      ),
    );
  }

  // ================= CALORIE CARD =================
  Widget _calorieCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          const Text(
            "1200 / 2000 kcal",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          _progressBar(),
          const SizedBox(height: 15),
          _macroRow(),
        ],
      ),
    );
  }

  // ================= PROGRESS BAR =================
  Widget _progressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Row(
        children: [
          _bar(25, Colors.redAccent),
          _bar(15, Colors.yellow),
          _bar(20, Colors.blueAccent),
          _bar(40, Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _bar(int flex, Color color) {
    return Expanded(
      flex: flex,
      child: Container(height: 10, color: color),
    );
  }

  // ================= MACROS =================
  Widget _macroRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        _MacroChip(label: "Protein", value: "35%", color: Colors.redAccent),
        _MacroChip(label: "Fats", value: "20%", color: Colors.orange),
        _MacroChip(label: "Carbs", value: "36%", color: Colors.blueAccent),
      ],
    );
  }

  // ================= ADD FOOD BUTTON =================
  Widget _addFoodButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () {},
          child: const Text(
            "+ Add Food",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // ================= TODAY'S PICK =================
  Widget _todayPick() {
    final foods = [
      ("Ice-Cream", 207),
      ("Cake", 335),
      ("Rice", 113),
      ("Banana", 89),
      ("Boiled Eggs", 143),
      ("Apple", 52),
    ];

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return _foodTile(foods[index].$1, foods[index].$2);
        },
      ),
    );
  }

  Widget _foodTile(String name, int kcal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.fastfood, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(
                Icons.local_fire_department,
                size: 16,
                color: Colors.grey,
              ),
              Text("$kcal kcal", style: const TextStyle(color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= MACRO CHIP =================
class _MacroChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MacroChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "$label  $value",
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
