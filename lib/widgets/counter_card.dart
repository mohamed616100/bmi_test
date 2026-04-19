import 'package:flutter/material.dart';
import '../colors.dart';
class CounterCard extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CounterCard({
    super.key,
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BmIColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: BmIColors.text1,
            ),
          ),
          SizedBox(height: 10),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 58,
              fontWeight: FontWeight.bold,
              color: BmIColors.text2,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton(Icons.remove, onDecrement),
              _buildButton(Icons.add, onIncrement),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        alignment: Alignment.center,
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: BmIColors.text1,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 30, color: Colors.white),
      ),
    );
  }
}
