import 'package:event/utils/app_dimensions.dart';
import 'package:event/utils/strings.dart';
import 'package:event/utils/text_styles.dart';
import 'package:event/utils/theme.dart';
import 'package:flutter/material.dart';

typedef CardToggleCallback = void Function();

class ExpandableCard extends StatelessWidget {
  final String title;
  final bool expanded;
  final Animation<double> animation;
  final CardToggleCallback onTap;
  final Widget content;
  final String plusAssetPath;
  final String minusAssetPath;

  const ExpandableCard({
    Key? key,
    required this.title,
    required this.expanded,
    required this.animation,
    required this.onTap,
    required this.content,
    this.plusAssetPath = AppStrings.plusIcon,
    this.minusAssetPath = AppStrings.minusIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: AppDimensions.cardElevation,
      borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        ),
        child: Column(
          children: [
            GestureDetector(
              onTap: onTap,
              child: AnimatedContainer(
                duration: Duration(milliseconds: AppDimensions.animationDuration.toInt()),
                padding: const EdgeInsets.all(AppDimensions.cardPadding),
                decoration: BoxDecoration(
                  color: expanded 
                      ? AppColors.expandedHeaderBackground
                      : Colors.transparent,
                  borderRadius: expanded 
                      ? BorderRadius.only(
                          topLeft: Radius.circular(AppDimensions.cardBorderRadius),
                          topRight: Radius.circular(AppDimensions.cardBorderRadius),
                          bottomLeft: Radius.circular(AppDimensions.headerBottomRadius),
                          bottomRight: Radius.circular(AppDimensions.headerBottomRadius),
                        )
                      : BorderRadius.circular(AppDimensions.cardBorderRadius),
                ),
                child: Row(
                  children: [
                    AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return AnimatedSwitcher(
                          duration: Duration(milliseconds: AppDimensions.animationDuration.toInt()),
                          transitionBuilder: (Widget child, Animation<double> anim) {
                            return ScaleTransition(
                              scale: anim,
                              child: child,
                            );
                          },
                          child: expanded
                              ? Image.asset(
                                  minusAssetPath,
                                  key: const ValueKey(AppStrings.minusKey),
                                  width: AppDimensions.iconWidth,
                                  height: AppDimensions.iconHeight,
                                  fit: BoxFit.cover,
                                )
                              : Image.asset(
                                  plusAssetPath,
                                  key: const ValueKey(AppStrings.plusKey),
                                  width: AppDimensions.iconWidth,
                                  height: AppDimensions.iconHeight,
                                  fit: BoxFit.cover,
                                ),
                        );
                      },
                    ),
                    const SizedBox(width: AppDimensions.iconSpacing),
                    Expanded(
                      child: Text(
                        title,
                        style: AppTextStyles.cardTitle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizeTransition(
              sizeFactor: animation,
              axisAlignment: -1.0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppDimensions.contentPaddingLeft,
                  AppDimensions.contentPaddingTop,
                  AppDimensions.contentPaddingRight,
                  AppDimensions.contentPaddingBottom,
                ),
                child: content,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
