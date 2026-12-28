import 'package:flutter/material.dart';
import 'package:fruit_hub/features/home/presentation/views/widgets/featured/featured_item.dart';

class FeatureList extends StatelessWidget {
  const FeatureList({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 342 / 158,   
      child: PageView.builder(
        itemCount: 4,
        itemBuilder: (context, index) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: FeaturedItem(),
          );
        },
      ),
    );
  }
}
