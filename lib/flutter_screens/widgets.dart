import 'package:flutter/material.dart';

class widgets extends StatefulWidget {
  const widgets({super.key});

  @override
  State<widgets> createState() => _widgetsState();
}

class _widgetsState extends State<widgets> {
  bool isLiked=false;
  @override
  Widget build(BuildContext context) {

    double screenSize=MediaQuery.of(context).size.height;
    double containerHeight=screenSize*0.020;
    containerHeight=containerHeight.clamp(120, 160);

    List<String> keyPoints=["Building block of UI","Everything is a widget","Immutable","Reusable components","Nested structure"];
    List<IconData> iconKeyPoints=[Icons.blur_on_outlined,Icons.widgets_sharp,Icons.security,Icons.published_with_changes_rounded,Icons.line_style];
    List<String> whyUsed=["Reusability","Easy to manage","Responsive UI","Consistent UI","Easy maintenance"];
    List<IconData> iconWhyUSed=[Icons.change_circle_rounded,Icons.code_off,Icons.phone_android,Icons.color_lens_rounded,Icons.settings_accessibility_rounded];

    return Scaffold(
      appBar: AppBar(foregroundColor: Colors.black,backgroundColor: Colors.grey,title: Text("Widgets"),actions: [IconButton(onPressed: () {
        setState(() {
          isLiked=!isLiked;
        });
      }, icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border,color: isLiked ? Colors.red : Colors.black,))],),
      body:



      ////----------definition----------//////////

      SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(9.0),
              child: Card(
                color: Colors.blueGrey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 40,width: 40,decoration: BoxDecoration(color: Colors.deepPurple,borderRadius: BorderRadius.circular(5)),child: Icon(Icons.now_widgets_outlined)),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left:9),
                          child: ListTile(
                              title: Text("Widgets",style: TextStyle(fontSize: 20,color: Colors.black),),
                              subtitle: Text("In Flutter, everything is a widget. A widget is a  building block of the user interface. It describes part of the UI on the screen.",style: TextStyle(fontSize: 15,color: Colors.black),)
                          ),
                        ),
                      ),
                      Image.asset(height: 100,width: 100,"assets/icons/widget.webp")
                    ],
                  ),
                ),),
            ),





            /////------key Points-----------/////

            Padding(
              padding: const EdgeInsets.only(left:6,right: 6),
              child: Card(
                  color: Colors.blueGrey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:6.0,top:6),
                        child: Row(
                          children: [
                            CircleAvatar(radius: 15,backgroundColor: Colors.deepPurple,child: Icon(Icons.star,color: Colors.black,)),
                            SizedBox(width: 6,),
                            Text("Key Points",style: TextStyle(fontSize: 18,color: Colors.black))
                          ],
                        ),
                      ),
                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: MediaQuery.of(context).size.width>700 ? 5 : 3,
                            crossAxisSpacing: 1,
                            mainAxisExtent: 100
                        ),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(0.5),
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10),side: BorderSide(color: Colors.indigo)),
                              color: Colors.blueGrey,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Icon(iconKeyPoints[index],color: Colors.black,),
                                    SizedBox(height: 10,),
                                    Text(keyPoints[index],textAlign:TextAlign.center,style: TextStyle(color: Colors.black),)
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        itemCount: keyPoints.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                      ),
                    ],
                  )
              ),
            ),


            /////------whyUsed-----------/////

            Padding(
              padding: const EdgeInsets.only(left:6,right: 6),
              child: Card(
                  color: Colors.blueGrey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:6.0,top:6),
                        child: Row(
                          children: [
                            CircleAvatar(radius: 17,backgroundColor: Colors.deepPurple,child: Icon(Icons.hourglass_disabled_outlined,color: Colors.black,)),
                            SizedBox(width: 6,),
                            Text("Why is it used",style: TextStyle(fontSize: 18,color: Colors.black))
                          ],
                        ),
                      ),
                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: MediaQuery.of(context).size.width>700 ? 5 : 3,
                            crossAxisSpacing: 1,
                            mainAxisExtent: 100
                        ),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(0.5),
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10),side: BorderSide(color: Colors.indigo)),
                              color: Colors.blueGrey,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Icon(iconWhyUSed[index],color: Colors.black,),
                                    SizedBox(height: 10,),
                                    Text(whyUsed[index],textAlign: TextAlign.center,style: TextStyle(color: Colors.black),)
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        itemCount: keyPoints.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                      ),
                    ],
                  )
              ),
            ),



            ///-----------Syntax------------//////


            Card(
              color: Colors.blueGrey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:6,top:6),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 17,child: Icon(Icons.code,color: Colors.black,),backgroundColor: Colors.deepPurple),
                        SizedBox(width: 6,),
                        Text("Syntax",style: TextStyle(fontSize: 18,color: Colors.black))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                          color: Colors.blueGrey,
                          shape: RoundedRectangleBorder(side: BorderSide(color: Colors.indigo),borderRadius: BorderRadiusGeometry.circular(10)),
                          child:
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('''
                       Text(
                         "Hello Flutter",
                         style: TextStyle(
                            fontSize: 20,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                         ),
                       )''',style: TextStyle(color: Colors.black),
                            ),
                          )
                      ),
                    ),
                  )
                ],
              ),
            ),



            ///-----------Output------------//////


            Card(
              color: Colors.blueGrey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:6,top:6),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 17,child: Icon(Icons.remove_red_eye,color: Colors.black,),backgroundColor: Colors.deepPurple),
                        SizedBox(width: 6,),
                        Text("Output Preview",style: TextStyle(fontSize: 18,color: Colors.black))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                        color: Colors.blueGrey,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(5),side: BorderSide(color: Colors.indigo)),
                        child: Text("Hello Flutter",style: TextStyle(fontSize: 19,color: Colors.black),textAlign: TextAlign.center,)
                    ),
                  )
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
