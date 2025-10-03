import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gban_store/constants/colors.dart';

import '../utils/screen_size.dart';
import 'menu_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, this.image, this.name, this.type, required this.index});
  final image;
  final name;
  final type;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        // Back button
        leading: Container(
          height: 50,
          width: 50,
          child: IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: Icon(CupertinoIcons.left_chevron, color: green3, size: 30,)
          ),
        ),
        actions: [
          // menu container
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => MenuScreen()));
            },
            child: Container(
              padding: EdgeInsets.all(8),
              height: AppMedia.height(context) * 0.1,
              width: AppMedia.width(context) * 0.2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset("assets/icons/menu.svg", color: green3,),
            ),
          ),
        ],
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image container bg
            Container(
              padding: EdgeInsets.all(20),
              height: AppMedia.height(context) * 0.39,
              width: AppMedia.width(context),
              decoration: BoxDecoration(
                color: green4,
                shape: BoxShape.circle
              ),
              child: Hero(
                  tag: index,
                  child: Container(
                    height: AppMedia.height(context) * 0.35,
                    width: AppMedia.width(context) * 0.8,
                    decoration: BoxDecoration(
                        color: green2.withOpacity(0.3),
                        shape: BoxShape.circle,
                        image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain)
                    ),
                  ),)
            ),
            SizedBox(height: 20,),
            Text("* * * * *", style: TextStyle(fontSize: 25, color: green2),),
            Text(name, style: TextStyle(color: fontColor, fontSize: 25, height: 1.3, fontWeight: FontWeight.w900),),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Type", style: TextStyle(color: green2, fontSize: 16, fontWeight: FontWeight.w800),),
                    Text(type, style: TextStyle(fontSize: 20, color: fontColor, fontWeight: FontWeight.w800, height: 2),)
                  ],
                ),
                SizedBox(width: AppMedia.width(context) * 0.2,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Species", style: TextStyle(color: green2, fontSize: 16, fontWeight: FontWeight.w800),),
                    Text("Strain", style: TextStyle(fontSize: 20, color: fontColor, fontWeight: FontWeight.w800, height: 2),),
                  ],
                )
              ],
            ),
            SizedBox(height: 15,),
            Text("Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore .", style: TextStyle(fontSize: 17, color: fontColor),),
            Expanded(child: Container()),
            SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 1st Button
                    Container(
                      height: AppMedia.height(context) * 0.06,
                      width: AppMedia.width(context) / 2.5,
                      decoration: BoxDecoration(
                          color: green2,
                          borderRadius: BorderRadius.circular(30)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: AppMedia.height(context) * 0.04,
                            width: AppMedia.width(context) * 0.1,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset("assets/icons/add_cart.svg", color: green1,),
                          ),
                          Text("Add to Bag", style: TextStyle(color: green1, fontWeight: FontWeight.w700,),)
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(14),
                      height: AppMedia.height(context) * 0.08,
                      width: AppMedia.width(context) * 0.18,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: btnGreen
                      ),
                      child: SvgPicture.asset("assets/icons/cart.svg", color: green2,),
                    )
                  ],
                )
            )
          ],
        ),
      ),
    );
  }
}
