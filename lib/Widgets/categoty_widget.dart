import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/Core/Helper/app_helper.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Models/category_model.dart';
import 'package:shop/Providers/category_provider.dart';
import 'package:shop/Screens/my_cart_screen.dart';
import 'package:shop/Widgets/custom_button.dart';

class CategotyWidget extends StatelessWidget {
  const CategotyWidget({
    super.key,
    required this.categoryModel,
    required this.provider,
    required this.index,
  });
  final CategoryModel categoryModel;
  final CategoryProvider provider;
  final int index;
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
                    onTap: () {
                      provider.addCategory(AppHelper.categories[index]);
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return buildShowModelBottomSheet(
                            context: context,
                            category: AppHelper.categories[index],
                          );
                        },
                      );
                    },
                    child: provider.getQuantity(categoryModel) == 0
                        ? SvgPicture.asset(AppAssets.imageButton)
                        : Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  provider.removeQuantity(categoryModel);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 2,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xffEBEBEB),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(child: Icon(Icons.remove)),
                                ),
                              ),
                              SizedBox(width: 4),
                              Text(
                                provider.getQuantity(categoryModel).toString(),
                                style: TextStyle(
                                  color: Color(0xff004AAC),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 4),
                              InkWell(
                                onTap: () {
                                  provider.addQuantity(categoryModel);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 2,
                                    vertical: 2,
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
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  buildShowModelBottomSheet({
    required CategoryModel category,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              category.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xff2F2F2F),
              ),
            ),
            SizedBox(height: 11.5),
            Row(
              children: [
                Text(
                  "Added to cart",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff959595),
                  ),
                ),
                SizedBox(width: 4),
                SvgPicture.asset(AppAssets.imageCheck),
              ],
            ),
            SizedBox(height: 24),
            CustomButton(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyCartScreen()),
                );
              },
              width: double.infinity,
              height: 40,
              borderRadius: 16,
              color: Color(0xff004AAC),
              child: Center(
                child: Text(
                  "View Cart",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            CustomButton(
              onTap: () {
                Navigator.of(context).pop();
              },
              width: double.infinity,
              height: 40,
              borderRadius: 16,
              color: Color(0xffffffff),
              border: Border.all(color: Color(0xff004AAC)),
              child: Center(
                child: Text(
                  "Continue Shopping ",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff004AAC),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
