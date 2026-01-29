import 'package:flutter/material.dart';

class AnswerItemModel {
  final String title;
  final VoidCallback onPress;
 
  AnswerItemModel({
    required this.title,
    required this.onPress,
    
  });
}

List<AnswerItemModel> answersForFirstQuestion = [
  AnswerItemModel(
    title: 'FootBall',
    onPress: () => debugPrint('fotball pressed'),
  ),
  AnswerItemModel(
    title: 'BasketBall',
    onPress: () => debugPrint('BasketBall pressed'),
  ),
  AnswerItemModel(
    title: 'VolleyBall',
    onPress: () => debugPrint('VolleyBall pressed'),
  ),
  AnswerItemModel(
    title: 'Kickboxing',
    onPress: () => debugPrint('Kickboxing pressed'),
  ),
];
List<AnswerItemModel> answersForSecondQuestion = [
  AnswerItemModel(title: 'Red', onPress: () => debugPrint('Red pressed')),
  AnswerItemModel(title: 'Green', onPress: () => debugPrint('Green pressed')),
  AnswerItemModel(title: 'Wite', onPress: () => debugPrint('Wite pressed')),
  AnswerItemModel(title: 'Blue', onPress: () => debugPrint('Blue pressed')),
];

List<AnswerItemModel> answersForTheerdQuestion = [
  AnswerItemModel(title: 'Lion', onPress: () => debugPrint('Lion pressed')),
  AnswerItemModel(title: 'Camel', onPress: () => debugPrint('Camel pressed')),
  AnswerItemModel(title: 'Tiger', onPress: () => debugPrint('Tiger pressed')),
  AnswerItemModel(title: 'Cat', onPress: () => debugPrint('Cat pressed')),
];
List<AnswerItemModel> answersForFouresQuestion = [
  AnswerItemModel(
    title: 'Flutter',
    onPress: () => debugPrint('Flutter pressed'),
  ),
  AnswerItemModel(title: 'Owl', onPress: () => debugPrint('Owl pressed')),
  AnswerItemModel(title: 'Pigeon', onPress: () => debugPrint('Pigeon pressed')),
  AnswerItemModel(title: 'Raven', onPress: () => debugPrint('Raven pressed')),
];
