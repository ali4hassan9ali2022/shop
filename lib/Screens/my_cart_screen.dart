import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/Core/Utils/app_assets.dart';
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
            "View Cart",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: size.height * 0.02),
            buildAppBar(),
            SizedBox(height: size.height * 0.05),
            buildTotalPrice(),
            SizedBox(height: size.height * 0.0471),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "4 Items",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff959595),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.03),
            buildListViewItem(),
          ],
        ),
      ),
    );
  }

  buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back_ios)),
          Text(
            "My Cart ",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xff2F2F2F),
            ),
          ),
          SvgPicture.asset(AppAssets.imageShoppingBasket),
        ],
      ),
    );
  }

  buildTotalPrice() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          buildTotol(title: "Items Total", price: "96,449"),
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
          buildTotol(title: "Total", price: "96,449"),
        ],
      ),
    );
  }

  buildTotol({required String title, required String price}) {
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

  buildListViewItem() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ListView.separated(
          itemCount: 10,
          itemBuilder: (context, index) => ItemWidget(),
          separatorBuilder: (context, index) => SizedBox(height: 16),
        ),
      ),
    );
  }
}
