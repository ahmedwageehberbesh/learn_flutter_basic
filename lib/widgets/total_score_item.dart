import 'package:flutter/material.dart';

class TotalScoreItem extends StatelessWidget {
  final int totalScore;
  final VoidCallback resetQuizeOnPressed;
  const TotalScoreItem({
    super.key,
    required this.totalScore,
    required this.resetQuizeOnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            'connratulations !',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'your total score is $totalScore',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: resetQuizeOnPressed,

            child: Text(
              'Restart Quiz',
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}
