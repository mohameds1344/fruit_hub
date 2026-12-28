import 'package:fruit_hub/core/utils/app_images.dart';

class BottomNavigationBarEntity {
  final String activeImage, inActiveImage;
  final String name;

  BottomNavigationBarEntity({
    required this.activeImage,
    required this.inActiveImage,
    required this.name,
  });
}

List<BottomNavigationBarEntity> get bottomNavigationBarItem => [
  BottomNavigationBarEntity(
    activeImage: Assets.imagesBoldHome,
    inActiveImage: Assets.imagesOutlineHome,
    name: 'الرئيسية',
  ),
  BottomNavigationBarEntity(
    activeImage: Assets.imagesBoldProduct,
    inActiveImage: Assets.imagesOutlineProduct,
    name: 'المنتجات',
  ),
   BottomNavigationBarEntity(
    activeImage: Assets.imagesBoldCart,
    inActiveImage: Assets.imagesOutlineCart,
    name: 'سلة التسوق',
  ),
  BottomNavigationBarEntity(
    activeImage: Assets.imagesBoldProfile,
    inActiveImage: Assets.imagesOutlineProfile,
    name: 'حسابي',
  ),
 
];
