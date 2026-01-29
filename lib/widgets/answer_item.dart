import 'package:flutter/material.dart';
import 'package:learn_flurrer_basic/models/answer_item_model.dart';

class AnswerItem extends StatelessWidget {
  final AnswerItemModel answerMap;
  final bool isThisAnserChosen;
  final VoidCallback questionindexchangecallback;
  const AnswerItem({
    super.key,
    required this.answerMap,
    required this.questionindexchangecallback,
    required this.isThisAnserChosen,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: InkWell(
          onTap: () {
            answerMap.onPress();
            questionindexchangecallback();
          },
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: isThisAnserChosen ? Colors.green : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.add,
                  size: 30,
                  color: isThisAnserChosen ? Colors.white : Colors.black,
                ),
                const SizedBox(width: 30),
                Text(
                  answerMap.title,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: isThisAnserChosen ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
        /*ElevatedButton(
          onPressed: () => {answerMap.onPress() , questionindexchangecallback()},
          child: Text(answerMap.title)*/
      ),
    );
  }
}
