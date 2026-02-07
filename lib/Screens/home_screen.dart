import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shop/Core/Helper/app_helper.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Providers/category_provider.dart';
import 'package:shop/Screens/my_cart_screen.dart';
import 'package:shop/Widgets/categoty_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer<CategoryProvider>(
            builder: (context, value, child) {
              return Column(
                children: [
                  SizedBox(height: size.height * 0.03), //! 8
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(AppAssets.imageLogo),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MyCartScreen(),
                            ),
                          );
                        },
                        child: value.carts.isNotEmpty
                            ? Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  SvgPicture.asset(
                                    AppAssets.imageShoppingBasket,
                                  ),
                                  Positioned(
                                    top: 0,
                                    left: -2,
                                    child: Container(
                                      padding: EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Color(0xffFF3838),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          value.carts.length.toString(),
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xffFFFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : SvgPicture.asset(AppAssets.imageShoppingBasket),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.03), //! 24
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                          GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 0.69,
                                ),
                            itemCount: AppHelper.categories.length,
                            itemBuilder: (context, index) {
                              return CategotyWidget(
                                index: index,
                                provider: value,
                                categoryModel: AppHelper.categories[index],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
