import 'package:event/utils/app_dimensions.dart';
import 'package:event/utils/strings.dart';
import 'package:event/utils/text_styles.dart';
import 'package:event/utils/theme.dart';
import 'package:flutter/material.dart';
import '../utils/common_widgets/BottomButtons.dart';
import '../utils/common_widgets/CustomStepper.dart';
import '../utils/common_widgets/ExpandableCard.dart';

class EventStepperPage extends StatefulWidget {
  const EventStepperPage({super.key});

  @override
  State<EventStepperPage> createState() => _EventStepperPageState();
}

class _EventStepperPageState extends State<EventStepperPage>
    with TickerProviderStateMixin {
  int _currentStep = 0;
  int _targetStep = 0;
  late final AnimationController _controller;
  late final Animation<double> _animation;

  Map<int, bool> _expandedCards = {};
  Map<int, AnimationController> _expandControllers = {};
  Map<int, Animation<double>> _expandAnimations = {};

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            _currentStep = _targetStep;
          });
          _controller.reset();
        }
      });

    for (int i = 0; i < AppStrings.cardTitles.length; i++) {
      _expandedCards[i] = false;
      _expandControllers[i] = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      );
      _expandAnimations[i] = CurvedAnimation(
        parent: _expandControllers[i]!,
        curve: Curves.easeInOut,
      );
    }
  }

  void _onStepTapped(int idx) {
    if (_targetStep == idx) return;
    setState(() {
      _targetStep = idx;
    });
    _controller.forward(from: 0.0);
  }

  void _toggleCard(int index) {
    setState(() {
      _expandedCards[index] = !_expandedCards[index]!;
      if (_expandedCards[index]!) {
        _expandControllers[index]!.forward();
      } else {
        _expandControllers[index]!.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    for (var controller in _expandControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppStrings.eventData,
          style: TextStyle(
            color: AppColors.titleTextColor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppStrings.backgroundImage,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.stepperHorizontalPadding),
                  child: CustomStepper(
                    currentStep: _currentStep,
                    targetStep: _targetStep,
                    animation: _animation,
                    onStepTapped: _onStepTapped,
                    steps: AppStrings.stepTitles,
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.stepperHorizontalPadding),
                    child: Column(
                      children: [
                        ...List.generate(AppStrings.cardTitles.length, (index) {
                          return Column(
                            children: [
                              ExpandableCard(
                                title: AppStrings.cardTitles[index],
                                expanded: _expandedCards[index]!,
                                animation: _expandAnimations[index]!,
                                onTap: () => _toggleCard(index),
                                content: Container(
                                  height: 200,
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                          );
                        }),
                        const Spacer(),
                        BottomButtons(
                          onSetupLater: () {},
                          onCancel: () {},
                          onNext: () {
                            if (_currentStep < AppStrings.stepTitles.length - 1) {
                              _onStepTapped(_currentStep + 1);
                            }
                          },
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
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
