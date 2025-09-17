import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:test_2/quiz_app/models/Questions.dart';

class QuestionController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation _animation;

  late PageController _pageController;
  PageController get pageController => this._pageController;

  Animation get animation => this._animation;

  final List<Question> _questions = sample_data.map((question) {
    return Question(
      id: question["id"],
      question: question["question"],
      answer: question["answer_index"],
      options: question["options"],
    );
  }).toList();

  List<Question> get questions => this._questions;

  bool _isAnswered = false;
  bool get isAnswered => this._isAnswered;

  int _correctAns = 0;
  int get correctAns => this._correctAns;

  int _selectedAns = 0;
  int get selectedAns => this._selectedAns;

  RxInt _questionNumber = 1.obs;
  RxInt get questionNumber => this._questionNumber;

  int _numOfCorrectAns = 0;
  int get numOfCorrectAns => this._numOfCorrectAns;

  @override
  void onInit() {
    _pageController = PageController();
    _animationController = AnimationController(
      duration: Duration(seconds: 60),
      vsync: this,
    );

    _animation = Tween(begin: 0.0, end: 1.0).animate(_animationController)
      ..addListener(() {
        update();
      });

    _animationController.forward().whenComplete(nextQuestion);

    super.onInit();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    _animationController.dispose();
    _pageController.dispose();
    super.onClose();
  }

  void checkAns(Question question, int selectedIdx) {
    _isAnswered = true;
    _correctAns = question.answer;
    _selectedAns = selectedIdx;

    if (_correctAns == _selectedAns) {
      _numOfCorrectAns++;
    }

    _animationController.stop();
    update();

    Future.delayed(Duration(seconds: 3), () {
      nextQuestion();
    });
  }

  void nextQuestion() {
    if (questionNumber.value != questions.length) {
      _isAnswered = false;

      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.decelerate,
      );

      // Reset the counter
      _animationController.reset();

      // Start the counter again
      _animationController.forward().whenComplete(nextQuestion);
    } else {
      _animationController.stop();
    }
  }

  void updateQuestionNum(int idx) {
    _questionNumber.value = idx + 1;
  }

  void reset() {
    _isAnswered = false;

    _correctAns = 0;

    _selectedAns = 0;

    _questionNumber = 1.obs;

    _numOfCorrectAns = 0;

    _animationController.reset();
    _pageController.jumpToPage(0);

    _animationController.forward().whenComplete(nextQuestion);

    update();
  }
}
