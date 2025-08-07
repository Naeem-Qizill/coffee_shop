import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.brown,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height*.33,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xff111111),Color(0xff313131)],begin: Alignment.topRight,end: Alignment.bottomLeft,),
                ),
              ),
            ],
          ),
          SafeArea(child: Padding(padding: EdgeInsets.all( 24,),child:
            Column(
              spacing: 24,
              children: [
                // SizedBox(
                //   height: 24,
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Location', style: TextStyle(color: Color(0xffA2A2A2),fontSize: 12)),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Bilzen, Tanjungbalai',
                              style: TextStyle(color:Color(0xffD8D8D8),fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                            Icon(Icons.keyboard_arrow_down_rounded,color: Colors.white,)
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search coffee',
                          prefixIcon: Icon(Icons.search,size: 20,),
                          prefixIconColor: Colors.white,
                          filled: true,
                          isDense: true,
                          hintStyle: TextStyle(color: Color(0xffA2A2A2),fontSize: 14),
                          fillColor: Color(0xff2A2A2A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Color(0xffC67C4E),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Center(
                        child: Icon(Icons.tune_rounded,color: Colors.white,),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 24,vertical: 13),
                  width: double.infinity,
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(image: AssetImage('assets/Banner.png'),fit: BoxFit.cover),
                  ),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 6,vertical: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xffED5151),
                        ),
                        child: Text('Promo',style: TextStyle(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w500),),
                      ),
                      Stack(
                        // fit: StackFit.passthrough,
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 30,
                            width:173,
                            color: Colors.black,
                          ),
                          Positioned(
                            top: -17,
                              child: Text('Buy one get',style: TextStyle(color: Colors.white,fontSize: 32,fontWeight: FontWeight.w500),)),
                        ],
                      ),
                      Stack(
                        // fit: StackFit.passthrough,
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 30,
                            width:140,
                            color: Colors.black,
                          ),
                          Positioned(
                            top: -17,
                              child: Text('one FREE',style: TextStyle(color: Colors.white,fontSize: 32,fontWeight: FontWeight.w500),)),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),)),
        ],
      ),
    );
  }
}
