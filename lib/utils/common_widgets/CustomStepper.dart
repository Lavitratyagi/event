import 'package:event/utils/app_dimensions.dart';
import 'package:event/utils/text_styles.dart';
import 'package:event/utils/theme.dart';
import 'package:flutter/material.dart';

typedef StepTapCallback = void Function(int index);

class CustomStepper extends StatelessWidget {
  final int currentStep;
  final int targetStep;
  final Animation<double> animation;
  final StepTapCallback onStepTapped;
  final List<String> steps;

  const CustomStepper({
    Key? key,
    required this.currentStep,
    required this.targetStep,
    required this.animation,
    required this.onStepTapped,
    required this.steps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalWidth = constraints.maxWidth - AppDimensions.stepperHorizontalPadding * 2;
        final int stepCount = steps.length;

        final double totalCircleWidth = AppDimensions.circleSize * (stepCount + 1);
        final double totalGaps = AppDimensions.gapFromCircle * 2 * (stepCount - 1);
        final double availableSpace = totalWidth - totalCircleWidth - totalGaps;
        final double lineWidth = availableSpace / (stepCount - 1);

        return SizedBox(
          height: AppDimensions.circleSize + AppDimensions.stepperLabelSpacing + AppDimensions.stepperLabelHeight,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: AppDimensions.circleSize / 2 - AppDimensions.lineThickness / 2,
                child: Row(
                  children: [
                    SizedBox(width: AppDimensions.circleSize / 2 + AppDimensions.gapFromCircle),
                    ...List.generate(stepCount - 1, (index) {
                      return Row(
                        children: [
                          Container(
                            width: lineWidth,
                            height: AppDimensions.lineThickness,
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                          if (index < stepCount - 2)
                            SizedBox(width: AppDimensions.gapFromCircle * 2 + AppDimensions.circleSize),
                        ],
                      );
                    }),
                    SizedBox(width: AppDimensions.circleSize / 2 + AppDimensions.gapFromCircle),
                  ],
                ),
              ),

              AnimatedBuilder(
                animation: animation,
                builder: (context, child) {
                  final int start = currentStep;
                  final int end = targetStep;
                  if (start == end) return const SizedBox.shrink();

                  final bool forward = end > start;
                  final double progress = animation.value;
                  final double segmentWidth = lineWidth + (AppDimensions.gapFromCircle * 2 + AppDimensions.circleSize);

                  double left, width;
                  if (forward) {
                    left = AppDimensions.circleSize / 2 + AppDimensions.gapFromCircle + AppDimensions.stepperInitialOffset;
                    left += start * segmentWidth;
                    final int stepsToCover = end - start;
                    final double totalDistance = stepsToCover * lineWidth +
                        (stepsToCover - 1) * (AppDimensions.gapFromCircle * 2 + AppDimensions.circleSize);
                    width = totalDistance * progress;
                  } else {
                    final int stepsToCover = start - end;
                    final double totalDistance = stepsToCover * lineWidth +
                        (stepsToCover - 1) * (AppDimensions.gapFromCircle * 2 + AppDimensions.circleSize);
                    left = AppDimensions.circleSize / 2 + AppDimensions.gapFromCircle + AppDimensions.stepperInitialOffset;
                    left += end * segmentWidth;
                    left += totalDistance * (1 - progress);
                    width = totalDistance * progress;
                  }

                  return Positioned(
                    top: AppDimensions.circleSize / 2 - AppDimensions.lineThickness / 2,
                    left: left,
                    child: Container(
                      height: AppDimensions.lineThickness,
                      width: width.clamp(0, double.infinity),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  );
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(stepCount, (index) {
                  bool isActive = !animation.isAnimating && index == currentStep;
                  bool isCompleted = index < currentStep;
                  
                  return Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () => onStepTapped(index),
                          child: Container(
                            width: AppDimensions.circleSize,
                            height: AppDimensions.circleSize,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted ? AppColors.primary : Colors.transparent,
                              border: Border.all(
                                color: (isActive || isCompleted) ? AppColors.primary : Colors.grey,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: isCompleted
                                  ? Icon(
                                      Icons.check,
                                      color: AppColors.white,
                                      size: AppDimensions.tickIconSize,
                                    )
                                  : Container(
                                      width: AppDimensions.innerCircleSize,
                                      height: AppDimensions.innerCircleSize,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isActive ? AppColors.primary : Colors.transparent,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppDimensions.stepperLabelSpacing),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            steps[index],
                            style: AppTextStyles.stepLabel.copyWith(
                              color: (isActive || isCompleted) ? AppColors.primary : Colors.grey,
                              fontWeight: (isActive || isCompleted) ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
