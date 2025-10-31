import 'package:flutter/material.dart';

// ---------------- Reusable Widgets ---------------- //

class LabeledValueBox extends StatelessWidget {
  final String label;
  final String value;
  final Widget icon;
  const LabeledValueBox({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF8d7959),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            height: 50,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFddbd8a),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: icon,
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 87, 75, 55),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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

class ValueSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const ValueSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(value: value, onChanged: onChanged),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "\$0",
                style: TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                "\$999,999",
                style: TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class LoanTermSelector extends StatelessWidget {
  final List<int> terms;
  final int selectedTerm;
  final ValueChanged<int> onSelect;

  const LoanTermSelector({
    super.key,
    required this.terms,
    required this.selectedTerm,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: terms.map((term) {
          final bool isSelected = term == selectedTerm;
          return GestureDetector(
            onTap: () => onSelect(term),
            child: Container(
              width: 45,
              height: 30,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF8d7959) : const Color(0xFFddbd8a),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Center(
                child: Text(
                  "$term",
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF8d7959),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ---------------- Home Screen ---------------- //

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _sliderValue = 0.2;
  int _selectedTerm = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 230, 190),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/mortage_calculator.png", width: 90, height: 40),
                    const Icon(Icons.dark_mode),
                  ],
                ),
              ),

              // --- Reusable sections ---
              LabeledValueBox(
                label: "Home Price",
                value: "150,000",
                icon: Image.asset("assets/dollar.png", width: 25, height: 25),
              ),
              ValueSlider(value: _sliderValue, onChanged: (v) => setState(() => _sliderValue = v)),

              const SizedBox(height: 30),

              LabeledValueBox(
                label: "Down Payment",
                value: "18,000",
                icon: Image.asset("assets/dollar.png", width: 25, height: 25),
              ),
              ValueSlider(value: _sliderValue, onChanged: (v) => setState(() => _sliderValue = v)),

              const SizedBox(height: 30),

              LabeledValueBox(
                label: "Interest Rate",
                value: "7.5",
                icon: Container(
                  width: 25,
                  height: 25,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xff8d7959),
                  ),
                  child: const Center(
                    child: Text("%", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // --- Loan Term ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Loan Term",
                      style: TextStyle(
                        color: Color(0xFF8d7959),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Years",
                      style: TextStyle(
                        color: Color(0xFF8d7959),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              LoanTermSelector(
                terms: const [30, 20, 15, 10],
                selectedTerm: _selectedTerm,
                onSelect: (term) => setState(() => _selectedTerm = term),
              ),

              const SizedBox(height: 20),

              // --- Start Date + Button ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Start Date",
                  style: TextStyle(
                    color: Color(0xFF8d7959),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8d7959),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text('Calculate'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
