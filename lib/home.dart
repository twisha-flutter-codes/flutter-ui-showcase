import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_dsa_app/profile_screens/feedbackScreen.dart';
import 'profile_screens/settingScreen.dart';
import 'profile_screens/AboutScreen.dart';
import 'navigation.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    double screenSize=MediaQuery.of(context).size.height;
    double cardHeight=screenSize*0.19;
    cardHeight=cardHeight.clamp(120, 180);
    return Scaffold(
     drawer: Drawer(
            child:
            ListView(
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: Colors.deepPurple),
                  child:
                  Center(
                    child: Center(
                      child: Column(
                          children: [

                            CircleAvatar(
                              radius: 35,
                              backgroundImage: AssetImage(
                                'assets/icons/profile.png',
                              ),
                            ),
                            SizedBox(height: 5,),
                            Text(
                              "Twisha",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Keep Learner",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ]
                      ),
                    ),
                  ),
                ),
                Column(
                    children: [
                      ListTile(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const navigation(),));
                        }, title: Text("Home"),
                        leading: Icon(Icons.home),

                      )
                      , ListTile(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen(),));
                          }, title: Text("Settings"),
                          leading: Icon(Icons.settings)
                      )
                      , ListTile(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const Aboutscreen(),));
                          }, title: Text("About us"),
                          leading: Icon(CupertinoIcons.exclamationmark_circle)
                      )
                      , ListTile(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const feedbackScreen(),));
                          },
                          title: Text("Feedback"),
                          leading: Icon(Icons.feedback)
                      ), ListTile(
                        title: Text("Logout"),
                        textColor: Colors.red,
                        leading: Icon(Icons.logout),
                        iconColor: Colors.red,
                      )
                    ]

                ),
              ],
            )
        ),


      body:
      Padding(
        padding: const EdgeInsets.all(12),
          child: SingleChildScrollView(
            child: Column(

                  children: [
                    /////------------titleBar--------------//////
              Stack(
              children: [
                Card(
                  color: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Builder(
                                    builder: (context) {
                                      return IconButton(onPressed: Scaffold.of(context).openDrawer, icon: Icon(Icons.menu,color: Colors.black,));
                                    }
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left:8.5),
                                    child: Row(
                                      children: [
                                        Text("Hi, Twisha ",style: TextStyle(fontSize: screenSize*0.040,fontWeight: FontWeight.bold,color:Colors.black)),
                                        Icon(Icons.waving_hand_rounded,color:Colors.black)
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left:8.5),
                                    child: Text("Let's Revise and grow together",style: TextStyle(fontSize: screenSize*0.030,fontWeight: FontWeight.w400,color:Colors.black)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                Positioned(
                  bottom: 0,
                  right:-14,
                  child:
                    Image.asset("assets/icons/girl.png",height: 110,width: 110),)
                  ]),
                    SizedBox(height: 10,),
            
            
            
                    /////--------------Cards---------------//////

                      Center(
                        child: Column(children:[
                            myCard(color: Colors.indigo.shade200,title: "Flutter",subtitle: "Explore widgets, concepts and examples",imagePath: "assets/icons/flutter-logo.png",screenSize: screenSize),
                            SizedBox(height: 10),
                            myCard(color: Colors.lightGreen.shade200,title: "DSA",subtitle: "Practice Data Structures & Algorithms",icon: Icons.data_object,screenSize: screenSize),
                            SizedBox(height: 10),
                            myCard(color: Colors.brown.shade200,title: "Practice Problems",subtitle: "Solve DSA problems with interactive inputs",icon: Icons.code,screenSize: screenSize)
                          ]),
                        ),

                  ],
                ),
          ),
        ),
    );
  }
  /////////////---------myCard function-------//////////////
  Widget myCard({required Color color,required String title,required String subtitle,IconData? icon,String? imagePath,required double screenSize}){
    double screenWidth=MediaQuery.of(context).size.width;
    double cardHeight=screenSize*0.22;
    double titleSize=screenSize*0.055;
    double subtitleSize=screenSize*0.030;
    cardHeight=cardHeight.clamp(120.0, 180.0);
    titleSize=titleSize.clamp(20.0, 28.0);
    subtitleSize =subtitleSize.clamp(18.0, 20.0);
    return Container(
        height:cardHeight,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: color
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 12,top: 10,bottom: 10),
            child: Row(
              children: [
                if(imagePath!=null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(height:screenSize*0.20,width: screenWidth*0.22,decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.white)
                        ,child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Image.asset(imagePath),
                        )),
                  ),
                if(icon!=null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(height:screenSize*0.20,width: screenWidth*0.22,decoration :BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.white),
                        child: Icon(icon,size: cardHeight*0.27,color:Colors.black)),
                  ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          title,
                          style: TextStyle(color: Colors.black,fontSize: titleSize ,fontWeight: FontWeight.bold)
                      ),
                      SizedBox(height: 10),
                      Text(
                          subtitle,
                          maxLines: 2,
                          style: TextStyle(color: Colors.black,fontSize:subtitleSize )
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
    );
  }
}