import 'package:flutter/material.dart';
import 'package:learn_flurrer_basic/models/question_item_model.dart';
import 'package:learn_flurrer_basic/widgets/answer_item.dart';
import 'package:learn_flurrer_basic/widgets/question_item.dart';
import 'package:learn_flurrer_basic/widgets/total_score_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentQuestionIndex = 0;
  int totalScore = 0;
  int anserChosen = -1;
  int resultScore = sampleQuestions.length * 10;
  bool showtotalScore = false;

  @override
  Widget build(BuildContext context) {
    debugPrint('total score is $totalScore');
    showtotalScore = totalScore >= resultScore;
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Home',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(color: Colors.white),
          ),
        ),
        backgroundColor: Colors.black87,
        elevation: 4,
      ),
      body: !showtotalScore
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    QuestionWidget(
                      sampleQuestions: sampleQuestions[currentQuestionIndex],
                    ),
                    const SizedBox(height: 20),
                    Column(
                      children: List.generate(
                        sampleQuestions[currentQuestionIndex]
                            .availableAnswers
                            .length,
                        (index) => AnswerItem(
                          answerMap: sampleQuestions[currentQuestionIndex]
                              .availableAnswers[index],
                          isThisAnserChosen: anserChosen == index,
                          questionindexchangecallback: () {
                            setState(() {
                              anserChosen = index;
                            });
                          },
                        ),
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            if (currentQuestionIndex + 1 <
                                sampleQuestions.length) {
                              currentQuestionIndex += 1;
                            }
                            totalScore += 10;
                            anserChosen = -1;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text("Next"),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : TotalScoreItem(
              totalScore: totalScore,
              resetQuizeOnPressed: () {
                setState(() {
                  currentQuestionIndex = 0;
                  totalScore = 0;
                  showtotalScore = false;
                });
              },
            ),
    );
  }
}
