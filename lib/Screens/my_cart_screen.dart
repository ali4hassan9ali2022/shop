import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shop/Core/Utils/app_assets.dart';
import 'package:shop/Models/category_model.dart';
import 'package:shop/Providers/category_provider.dart';
import 'package:shop/Widgets/custom_button.dart';
import 'package:shop/Widgets/item_widget.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: CustomButton(
        margin: EdgeInsets.symmetric(horizontal: 16),
        width: double.infinity,
        height: 50,
        borderRadius: 16,
        color: Color(0xff004AAC),
        child: Center(
          child: Text(
            "Checkout",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Consumer<CategoryProvider>(
          builder: (context, value, child) {
            return Column(
              children: [
                SizedBox(height: size.height * 0.02),
                buildAppBar(provider: value, context: context),
                SizedBox(height: size.height * 0.05),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        buildTotalPrice(provider: value),
                        SizedBox(height: size.height * 0.0471),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "${value.carts.length} Items",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff959595),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.03),
                        buildListViewItem(
                          provider: value,
                          itemCount: value.carts.length,
                          category: value.carts.keys.toList(),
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
    );
  }

  buildAppBar({
    required CategoryProvider provider,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          Text(
            "My Cart",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xff2F2F2F),
            ),
          ),
          provider.carts.isNotEmpty
              ? Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(AppAssets.imageShoppingBasket),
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
                            provider.carts.length.toString(),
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
        ],
      ),
    );
  }

  buildTotalPrice({required CategoryProvider provider}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          buildTotal(
            title: "Items Total",
            price: provider.getTotalPrice().toStringAsFixed(3),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Shipping Fee",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff959595),
                ),
              ),
              Text(
                "Free",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff06AD00),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          buildTotal(
            title: "Total",
            price: provider.getTotalPrice().toStringAsFixed(3),
          ),
        ],
      ),
    );
  }

  buildTotal({required String title, required String price}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xff959595),
          ),
        ),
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
              price,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xff2F2F2F),
              ),
            ),
          ],
        ),
      ],
    );
  }

  buildListViewItem({
    required List<CategoryModel> category,
    required int itemCount,
    required CategoryProvider provider,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        itemBuilder: (context, index) =>
            ItemWidget(provider: provider, categoryModel: category[index]),
        separatorBuilder: (context, index) => SizedBox(height: 16),
      ),
    );
  }
}
