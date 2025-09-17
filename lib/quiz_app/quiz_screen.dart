import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:test_2/quiz_app/constants.dart';
import 'package:test_2/quiz_app/controllers/question_controller.dart';
import 'package:test_2/quiz_app/models/Questions.dart';
import 'package:websafe_svg/websafe_svg.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    QuestionController _questionController = Get.put(QuestionController());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        // elevation: 0,
        actions: [
          MaterialButton(
            splashColor: Colors.transparent,
            elevation: 0,
            onPressed: () {},
            child: Text("Skip", style: TextStyle(color: Colors.white)),
          ),
          MaterialButton(
            splashColor: Colors.transparent,
            elevation: 0,
            onPressed: () {
              _questionController.reset();
            },
            child: Text("Reset", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Body(),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    QuestionController _questionController = Get.put(QuestionController());
    return Stack(
      fit: StackFit.expand,
      children: [
        WebsafeSvg.asset("assets/icons/bg.svg", fit: BoxFit.cover),
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kDefaultPadding,
                ),
                child: ProgressBar(),
              ),
              SizedBox(height: kDefaultPadding),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kDefaultPadding,
                ),
                child: Obx(() {
                  return Text.rich(
                    TextSpan(
                      text:
                          "Question ${_questionController.questionNumber.value}",
                      style: TextStyle(color: kSecondaryColor, fontSize: 32),
                      children: [
                        TextSpan(
                          text: "/${_questionController.questions.length}",
                          style: TextStyle(
                            color: kSecondaryColor,
                            fontSize: 26,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
              Divider(thickness: 1.5, color: kSecondaryColor),
              SizedBox(height: kDefaultPadding),
              Expanded(
                child: PageView.builder(
                  controller: _questionController.pageController,
                  itemCount: _questionController.questions.length,
                  physics: NeverScrollableScrollPhysics(),
                  onPageChanged: _questionController.updateQuestionNum,
                  itemBuilder: (context, index) {
                    return QuestionCard(
                      question: _questionController.questions[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class QuestionCard extends StatelessWidget {
  const QuestionCard({super.key, required this.question});
  final Question question;

  @override
  Widget build(BuildContext context) {
    QuestionController _questionController = Get.put(QuestionController());
    return Container(
      margin: EdgeInsets.symmetric(horizontal: kDefaultPadding),
      padding: EdgeInsets.all(kDefaultPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Text(
            question.question,
            style: TextStyle(color: kBlackColor, fontSize: 18),
          ),
          SizedBox(height: kDefaultPadding / 2),
          ...List.generate(question.options.length, (index) {
            return Option(
              title: question.options[index],
              opIndex: index,
              onPress: () {
                _questionController.checkAns(question, index);
              },
            );
          }),
        ],
      ),
    );
  }
}

class Option extends StatelessWidget {
  const Option({
    super.key,
    required this.title,
    required this.opIndex,
    required this.onPress,
  });

  final String title;
  final int opIndex;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuestionController>(
      init: QuestionController(),
      builder: (questionController) {
        Color getRightColor() {
          if (questionController.isAnswered) {
            if (opIndex == questionController.correctAns) {
              return kGreenColor;
            } else if (opIndex == questionController.selectedAns &&
                opIndex != questionController.correctAns) {
              return kRedColor;
            }
          }
          return kGrayColor;
        }

        return InkWell(
          onTap: onPress,
          child: Container(
            margin: EdgeInsets.only(top: kDefaultPadding),
            padding: EdgeInsets.all(kDefaultPadding),
            decoration: BoxDecoration(
              border: Border.all(color: getRightColor()),
              borderRadius: BorderRadius.all(Radius.circular(15)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${opIndex + 1}. ${title}",
                  style: TextStyle(color: getRightColor(), fontSize: 16),
                ),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: getRightColor() == kGrayColor
                        ? Colors.transparent
                        : getRightColor(),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: getRightColor()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 35,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF3F4768), width: 3),
        borderRadius: BorderRadius.circular(50),
      ),
      child: GetBuilder<QuestionController>(
        init: QuestionController(),
        builder: (controller) {
          return Stack(
            children: [
              // LayoutBuilder provides the available space for Container
              // using constraints.maxWidth It will be helpful in animating the ProgressBar
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    width: constraints.maxWidth * controller.animation.value,
                    decoration: BoxDecoration(
                      gradient: kPrimaryGradient,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  );
                },
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kDefaultPadding / 2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${(controller.animation.value * 60).toString().substring(0, 2).replaceAll(".", "")} sec",
                        style: TextStyle(color: Colors.white),
                      ),
                      WebsafeSvg.asset("assets/icons/clock.svg"),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
