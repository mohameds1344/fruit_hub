import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruit_hub/core/utils/app_colors.dart';
import 'package:fruit_hub/core/utils/app_text_style.dart';
import 'package:fruit_hub/features/home/domin/entities/bottom_navigation_bar_entity.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isActive,
    required this.bottomNavigationBarEntity,
  });

  final BottomNavigationBarEntity bottomNavigationBarEntity;
  final bool isActive;

  static const duration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFEEEEEE) : const Color(0x00EEEEEE),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: duration,
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor.withValues(alpha: isActive ? 1 : 0),
            ),
            child: isActive
                ? SvgPicture.asset(bottomNavigationBarEntity.activeImage)
                : SvgPicture.asset(
                    bottomNavigationBarEntity.inActiveImage,
                    width: 24,
                    height: 24,
                  ),
          ),
          AnimatedSize(
            duration: duration,
            curve: Curves.easeInOut,
            alignment: AlignmentDirectional.centerStart,
            child: isActive
                ? Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, end: 8),
                    child: Text(
                      bottomNavigationBarEntity.name,
                      style: AppTextStyle.semiBold11.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
