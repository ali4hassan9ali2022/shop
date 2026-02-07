import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Models/category_model.dart';

class CategotyWidget extends StatelessWidget {
  const CategotyWidget({super.key, required this.categoryModel, this.onTap});
  final CategoryModel categoryModel;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    // var size = MediaQuery.sizeOf(context);
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 19),
          decoration: BoxDecoration(
            color: Color(0xffebebeb),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(child: Image.asset(categoryModel.image)),
        ),
        SizedBox(height: 8), //! 8
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              Text(
                categoryModel.title,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff2F2F2F),
                ),
              ),
              SizedBox(height: 4), //! 4
              Row(
                children: [
                  Icon(Icons.star, color: Color(0xffFFC039), size: 16),
                  SizedBox(width: 4),
                  Text(
                    "4.5 (132 reviews)",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff6F7C8E),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${categoryModel.price} EGP",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2F2F2F),
                    ),
                  ),
                  InkWell(
                    onTap: onTap,
                    
                    child: SvgPicture.asset(AppAssets.imageShoppingBasket)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
