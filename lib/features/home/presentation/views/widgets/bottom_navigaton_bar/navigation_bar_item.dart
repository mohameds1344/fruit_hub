import 'package:flutter/material.dart';
import 'package:fruit_hub/features/home/domin/entities/bottom_navigation_bar_entity.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/bottom_navigaton_bar/active_navigation_bar_item.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/bottom_navigaton_bar/in_active_navigation_bar_item.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isActive,
    required this.bottomNavigationBarEntity,
  });

  final BottomNavigationBarEntity bottomNavigationBarEntity;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActiveItem(
          image: bottomNavigationBarEntity.activeImage,
          text: bottomNavigationBarEntity.name,
        )
        : InActiveItem(image: bottomNavigationBarEntity.inActiveImage);
  }
}
