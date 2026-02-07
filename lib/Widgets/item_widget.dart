import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Models/category_model.dart';
import 'package:shop/Providers/category_provider.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    required this.categoryModel,
    required this.provider,
  });
  final CategoryModel categoryModel;
  final CategoryProvider provider;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 9, vertical: 29),
          decoration: BoxDecoration(
            color: Color(0xffebebeb),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Image.asset(categoryModel.image, width: 54, height: 37),
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          categoryModel.title.trim().split(" ").first,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff2F2F2F),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          categoryModel.title,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff959595),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      provider.removeCategory(categoryModel);
                    },
                    child: SvgPicture.asset(AppAssets.imageDelete),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "EGP",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff6F7C8E),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        categoryModel.price.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff2F2F2F),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          provider.removeQuantity(categoryModel);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xffEBEBEB),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(child: Icon(Icons.remove)),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        provider.getQuantity(categoryModel).toString(),
                        style: TextStyle(
                          color: Color(0xff004AAC),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          provider.addQuantity(categoryModel);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff004AAC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
