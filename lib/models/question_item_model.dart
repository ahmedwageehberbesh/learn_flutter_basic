import 'package:learn_flurrer_basic/models/answer_item_model.dart';

class QuestionItemModel {
  final String title;
  final List<AnswerItemModel> availableAnswers;
  QuestionItemModel({required this.title, required this.availableAnswers});
}

List<QuestionItemModel> sampleQuestions = [
  QuestionItemModel(
    title: "What is your favorite sport ?",
    availableAnswers: answersForFirstQuestion,
  ),
  QuestionItemModel(
    title: "What is your favorite color ?",
    availableAnswers: answersForSecondQuestion,
  ),
  QuestionItemModel(
    title: "What is your favorite animal?",
    availableAnswers: answersForTheerdQuestion,
  ),
  QuestionItemModel(
    title: "What is your favorite bird  ?",
    availableAnswers: answersForFouresQuestion,
  ),
];
