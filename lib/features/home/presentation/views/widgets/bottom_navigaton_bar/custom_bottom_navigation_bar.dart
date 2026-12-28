import 'package:flutter/material.dart';
import 'package:fruit_hub/features/home/domin/entities/bottom_navigation_bar_entity.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/bottom_navigaton_bar/navigation_bar_item.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width:double.infinity,
      height: 70,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 25,
            offset: Offset(0, -2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          ...bottomNavigationBarItem.asMap().entries.map((e) {
            var index = e.key;
            var entity = e.value;
            return TweenAnimationBuilder<double>(
              tween: Tween(end: selectedIndex == index ? 3 : 2),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              builder: (context, value, child) {
                return Expanded(flex: (value * 100).round(), child: child!);
              },
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => selectedIndex = index),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: NavigationBarItem(
                      isActive: selectedIndex == index,
                      bottomNavigationBarEntity: entity,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
