import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gban_store/constants/colors.dart';
import 'package:gban_store/screens/detail_screen.dart';
import 'package:gban_store/screens/menu_screen.dart';
import 'package:gban_store/utils/screen_size.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;


  @override
  Widget build(BuildContext context) {

    // build Category
    Widget _buildCategory(String label, int index){
      bool isSelected = selectedIndex == index;
      return GestureDetector(
        onTap: ()=>{
          setState(() {
            selectedIndex = index;
          })
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: Text(label, style: TextStyle(fontSize: 20, color: isSelected? fontColor : Colors.grey, fontWeight: isSelected? FontWeight.w700: FontWeight.w400),),
        ),
      );
    }
    // build card
    Widget _buildCard(String name, String type, String image, int index){
      return GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(name: name, image: image, type: type, index: index,)));
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: Stack(
            children: [
              // green Background Container
              Container(
                height: AppMedia.height(context) * 0.45,
                width: AppMedia.width(context) * 0.5,
                decoration: BoxDecoration(
                    color: index%2 == 0?green1 : green2,
                    borderRadius: BorderRadius.circular(100)
                ),
              ),
              // Image container
              Positioned(
                  top: AppMedia.height(context) * 0.02,
                  right: AppMedia.width(context) * 0.03,
                  child: Hero(
                      tag: index,
                      child: Container(
                        height: AppMedia.height(context) * 0.2,
                        width: AppMedia.width(context) * 0.45,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: index%2 == 0?green2.withOpacity(0.5) : green3.withOpacity(0.2),
                            image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain)
                        ),
                      ))
              ),
              // Add to cart button
              Positioned(
                  top: AppMedia.height(context) * 0.12,
                  right: AppMedia.width(context) * 0.02,
                  child: Container(
                    padding: EdgeInsets.all(18),
                    height: AppMedia.height(context) * 0.1,
                    width: AppMedia.width(context) * 0.15,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: green4.withOpacity(0.6)
                    ),
                    child: SvgPicture.asset("assets/icons/add_cart.svg", color: green3,),
                  )
              ),
              // Text Container
              Positioned(
                  top: AppMedia.height(context) * 0.23,
                  left: AppMedia.width(context) * 0.08,
                  child: Container(
                    height: AppMedia.height(context) * 0.2,
                    width: AppMedia.width(context) * 0.4,
                    decoration: BoxDecoration(
                        color: Colors.transparent
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("*****", style: TextStyle(color: index%2 ==0?green4 : green1, fontSize: 16),),
                        Text(type, style: TextStyle(color: index%2 ==0?green4 : green1, fontSize: 16),),
                        Text(name, style: TextStyle(color: index%2 ==0?green4 : green1, fontSize: 20, fontWeight: FontWeight.w900),),
                        SizedBox(height: 10,),
                        Text("1 Oz / 300 g", style: TextStyle(color: index%2 ==0?green4 : green1, fontSize: 16),)
                      ],
                    ),
                  )
              )
            ],
          ),
        ),
      );
    }

    // card list
    List<Widget> _cardList = [
      _buildCard("Thunderfuck\nStrain", "Aloudon", "assets/images/thunderfuck_strain.png", 0),
      _buildCard("Wedding\nCake", "Ruderalis", "assets/images/wedding_cake.png", 1),
      _buildCard("PineApple\nExpress", "Sativa", "assets/images/pineapple_express.png", 2),
      _buildCard("OG Kush\nStrain", "Hindu kush", "assets/images/og_kush_strain.png", 3),
      _buildCard("Ice Cream\nCake", "Indica", "assets/images/ice_cream_cake.png", 4),
      _buildCard("Blue\nDream", "Hybrid strain", "assets/images/blue_dream.png", 5),
      _buildCard("Super Silver\nHaze", "Sativa", "assets/images/super_silver_haze.png", 6),

    ];
    // category list
    List<Widget> _catList = [
      _buildCategory("Flowers", 0),
      _buildCategory("Seeds", 1),
      _buildCategory("Edibles", 2),
      _buildCategory("Pre Rolls", 3),
      _buildCategory("Cannabis Oils", 4),
      _buildCategory("CBD Products", 5),
      _buildCategory("Vaping", 6),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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
          )
        ],
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Text
            Text("Marijuana\nFlowers.", style: TextStyle(color: fontColor, fontWeight: FontWeight.w800, fontSize: 30, height: 1.2),),

            SizedBox(height: 30,),
            // category scroll list
            SizedBox(
              height: 25,
              width: AppMedia.width(context),
              child: ListView.builder(
                itemCount: _catList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, int index){
                    return _catList[index];
                  }
                  ),
            ),
            SizedBox(height: 40,),
            // flower scroll list
            Container(
              height: AppMedia.height(context) * 0.49,
              width: AppMedia.width(context),
              child: ListView.builder(
                itemCount: _cardList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, int index){
                    return _cardList[index];
                  }),
            ),
            Expanded(child: Container()),

            // cart container
            Align(
              alignment: Alignment.bottomRight,
              child: Container(
                margin: EdgeInsets.only(bottom: 10),
                padding: EdgeInsets.all(14),
                height: AppMedia.height(context) * 0.1,
                width: AppMedia.width(context) * 0.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: btnGreen
                ),
                child: SvgPicture.asset("assets/icons/cart.svg", color: green2,),
              ),
            )

          ],
        ),
      ),
    );
  }
}
