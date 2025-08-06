import 'package:event/utils/app_dimensions.dart';
import 'package:event/utils/app_gradients.dart';
import 'package:event/utils/strings.dart';
import 'package:event/utils/text_styles.dart';
import 'package:event/utils/theme.dart';
import 'package:flutter/material.dart';

typedef ButtonCallback = void Function();

class BottomButtons extends StatelessWidget {
  final ButtonCallback onSetupLater;
  final ButtonCallback onCancel;
  final ButtonCallback onNext;

  const BottomButtons({
    Key? key,
    required this.onSetupLater,
    required this.onCancel,
    required this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: AppDimensions.buttonHeight,
          decoration: BoxDecoration(
            gradient: AppGradients.primary,
            borderRadius: BorderRadius.circular(AppDimensions.buttonBorderRadius),
          ),
          child: Container(
            margin: const EdgeInsets.all(AppDimensions.buttonMargin),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppDimensions.innerButtonBorderRadius),
            ),
            child: TextButton(
              onPressed: onSetupLater,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.innerButtonBorderRadius),
                ),
              ),
              child: ShaderMask(
                shaderCallback: (bounds) => AppGradients.primary.createShader(Offset.zero & bounds.size),
                blendMode: BlendMode.srcIn,
                child: const Text(
                  AppStrings.setupLater,
                  style: AppTextStyles.buttonText,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.buttonSpacing),
        Row(
          children: [
            Expanded(
              child: Container(
                height: AppDimensions.buttonHeight,
                decoration: BoxDecoration(
                  gradient: AppGradients.primary,
                  borderRadius: BorderRadius.circular(AppDimensions.buttonBorderRadius),
                ),
                child: Container(
                  margin: const EdgeInsets.all(AppDimensions.buttonMargin),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.innerButtonBorderRadius),
                  ),
                  child: TextButton(
                    onPressed: onCancel,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.innerButtonBorderRadius),
                      ),
                    ),
                    child: ShaderMask(
                      shaderCallback: (bounds) => AppGradients.primary.createShader(Offset.zero & bounds.size),
                      blendMode: BlendMode.srcIn,
                      child: const Text(
                        AppStrings.cancel,
                        style: AppTextStyles.buttonText,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.buttonSpacing),
            Expanded(
              child: Container(
                height: AppDimensions.buttonHeight,
                decoration: BoxDecoration(
                  gradient: AppGradients.next,
                  borderRadius: BorderRadius.circular(AppDimensions.buttonBorderRadius),
                ),
                child: TextButton(
                  onPressed: onNext,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.white,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.buttonBorderRadius),
                    ),
                  ),
                  child: const Text(
                    AppStrings.next,
                    style: AppTextStyles.buttonTextWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
