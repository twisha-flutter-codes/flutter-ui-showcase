import 'package:flutter/material.dart';
class Aboutscreen extends StatefulWidget {
  const Aboutscreen({super.key});

  @override
  State<Aboutscreen> createState() => _AboutscreenState();
}

class _AboutscreenState extends State<Aboutscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          title: Text("About Us"),
          centerTitle: true,
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.black,

        ), backgroundColor: Colors.grey,
        body:


        ListView(
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child:
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                          children: [
                            Icon(Icons.info,size: 35,),
                            SizedBox(width: 10,)
                            ,
                            Text("About Us",style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold,))

                          ]

                      ),
                      SizedBox(height: 10,),
                      Text(
                        "Flutter UI Showcase App",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.blueGrey,
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        "A modern Flutter application created to practice UI development and explore Flutter's core concepts.",
                        style: TextStyle(fontSize: 16),
                      ),

                      SizedBox(height: 15),

                      Text(
                          "This project showcases widget implementation, screen navigation, responsive design, and theme management.",
                          style: TextStyle(fontSize: 16)),
                      SizedBox(height: 20),
                      Text(
                        "Features",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                      SizedBox(height: 15,),



                      Text("• Interactive DSA Topic Learning"),
                      Text("• Hands-on DSA Practice Problems"),
                      Text("• Flutter Concepts and Widgets Showcase"),
                      Text("• Widgets Used Reference Screen"),
                      Text("• Light and Dark Mode Support"),
                      Text("• Responsive UI Design"),
                      Text("• Profile, Settings and Feedback Screens"),

                      SizedBox(height: 20),
                      Text(
                        "Developer",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),   SizedBox(height: 10),
                      Text("Ms. Tanisha Bhambhani"),
                      Text("Ms. Twinkle Kuntar"),



                      SizedBox(height: 20),
                      Text(
                        "Version",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text("1.0.0"),

                      SizedBox(height: 25),

                      Center(
                        child: Text(
                            "\"Learning by Building Real Projects\"",
                            style: TextStyle(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey.shade700,)
                        ),
                      )


                    ]
                ),
              ),
            )
          ],
        )

    );
  }
}
