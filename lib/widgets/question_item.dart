import 'package:flutter/material.dart';
import 'package:learn_flurrer_basic/models/question_item_model.dart';

class QuestionWidget extends StatelessWidget {
  final QuestionItemModel sampleQuestions;
  const QuestionWidget({super.key, required this.sampleQuestions});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16, bottom: 16),
      child: Column(
        children: [
          Text(
            sampleQuestions.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 10),
          Text(
            "Answers and get points",
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
