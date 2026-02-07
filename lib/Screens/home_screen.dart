import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/Core/Helper/app_helper.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Models/category_model.dart';
import 'package:shop/Screens/my_cart_screen.dart';
import 'package:shop/Widgets/categoty_widget.dart';
import 'package:shop/Widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: size.height * 0.02), //! 8
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppAssets.imageLogo),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MyCartScreen()),
                      );
                    },
                    child: SvgPicture.asset(AppAssets.imageShoppingBasket),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.03), //! 24
              Text(
                "Recommendations",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff2F2F2F),
                ),
              ),
              SizedBox(height: size.height * 0.016), //! 14
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.70,
                  ),
                  itemCount: AppHelper.categories.length,
                  itemBuilder: (context, index) {
                    return CategotyWidget(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return buildShowModelBottomSheet(
                              category: AppHelper.categories[index],
                            );
                          },
                        );
                      },
                      categoryModel: AppHelper.categories[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  buildShowModelBottomSheet({required CategoryModel category}) {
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
              ],
            ),
            SizedBox(height: 24),
            CustomButton(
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
