import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gban_store/constants/colors.dart';
import 'package:gban_store/utils/screen_size.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // White BG
          Container(
            color: Colors.white,
          ),

          // Top right green container
          Positioned(
              top: AppMedia.height(context) * -0.05,
              right: AppMedia.width(context) * -0.1,
              child: Container(
                height: AppMedia.height(context) * 0.4,
                width: AppMedia.width(context) * 0.8,
                decoration: BoxDecoration(
                    color: green1,
                    shape: BoxShape.circle
                ),
              )
          ),

          // Bottom right green container
          Positioned(
              bottom: AppMedia.height(context) * -0.08,
              right: AppMedia.width(context) * - 0.05,
              child: Container(
                height: AppMedia.height(context) * 0.3,
                width: AppMedia.width(context) * 0.4,
                decoration: BoxDecoration(
                    color: green2,
                    shape: BoxShape.circle
                ),
              )
          ),

          // random rounder container behind the text
          Positioned(
            bottom: AppMedia.height(context) * 0.3,
              left: AppMedia.width(context) * 0.07,
              child: Container(
                height: AppMedia.height(context) * 0.1,
                width: AppMedia.width(context) * 0.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: green4

                ),
              )
          ),

          // Menu text container
          Positioned(
              top: AppMedia.height(context) * 0.28,
              left: AppMedia.width(context) * 0.1,
              child: Container(
                padding: EdgeInsets.only(left: 10),
                height: AppMedia.height(context) * 0.5,
                width: AppMedia.width(context) * 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Flowers", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("Seeds", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("Edibles", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("Pre Rolls", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("Cannabis Oils", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("CBD Products", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                    Text("Vaping", style: TextStyle(color: fontColor, fontSize: 25, fontWeight: FontWeight.w800),),
                    SizedBox(height: 25,),
                  ],
                ),
              )
          ),
          
          // bottom Text
          Positioned(
            bottom: AppMedia.height(context) * 0.05,
              left: AppMedia.width(context) * 0.1,
              child: Container(
                child: Text("Settings", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),),
              )
          ),
          
          // Quit button
          Positioned(
              right: AppMedia.width(context) * 0.1,
              top: AppMedia.height(context) * 0.06,
              child: GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Container(
                  height: 55,
                  width: 55,
                  child: SvgPicture.asset("assets/icons/cross.svg", color: Colors.white,),
                ),
              )
          )
        ],
      ),
    );
  }
}
