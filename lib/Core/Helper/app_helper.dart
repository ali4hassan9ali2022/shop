

import '../../Models/category_model.dart';
import '../Utils/app_assets.dart';

abstract final class AppHelper {
  static List<CategoryModel> categories = [
    CategoryModel(
      image: AppAssets.imageTV52,
      title: "Samsung 65-Inch Neo QLED 4K Smart TV QA6",
      price: "32,899",
    ),
    CategoryModel(
      image: AppAssets.imageTV28,
      title: "Apple 2025 MacBook Air 13-inch Laptop with",
      price: "51,000",
    ),
    CategoryModel(
      image: AppAssets.imageWatch,
      title: "POLAR Ignite 3 GPS Smartwatch iPhone",
      price: "19,500",
    ),
    CategoryModel(
      image: AppAssets.imageHeadphone,
      title: "Soundcore by Anker Life Q30 Hybrid Active Noise",
      price: "3,950",
    ),
    CategoryModel(
      image: AppAssets.imagePhone,
      title: "HONOR 400 5G Smartphone, 200MP AI",
      price: "21,999",
    ),
    CategoryModel(
      image: AppAssets.imageBag,
      title: "JBL Go 4 Portable Bluetooth Speaker with I",
      price: "1,899",
    ),
  ];
}
