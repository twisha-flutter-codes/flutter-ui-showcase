import 'package:flutter/material.dart';

class images extends StatefulWidget {
  const images({super.key});

  @override
  State<images> createState() => _imagesState();
}

class _imagesState extends State<images> {
  bool isLiked=false;
  @override
  Widget build(BuildContext context) {

    double screenSize=MediaQuery.of(context).size.height;
    double containerHeight=screenSize*0.020;
    containerHeight=containerHeight.clamp(120, 160);

    List<String> keyPoints = ["Visual content","Supports images","Built-in icons","Resizable elements","Customize appearance"];
    List<IconData> iconKeyPoints = [Icons.image, Icons.cloud_download, Icons.insert_emoticon, Icons.photo_size_select_large, Icons.brush];
    List<String> whyUsed = ["Improve UI design","User engagement","Represent actions","Display content","Enhance experience"];
    List<IconData> iconWhyUSed = [Icons.palette, Icons.favorite, Icons.touch_app, Icons.photo_library, Icons.visibility];

    return Scaffold(
      appBar: AppBar(foregroundColor: Colors.black,backgroundColor: Colors.grey,title: Text("Images & Icons"),actions: [IconButton(onPressed: () {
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
                              title: Text("Images & Icons",style: TextStyle(fontSize: 20,color: Colors.black),),
                              subtitle: Text(
                                "Images and Icons are used to display visual elements in a Flutter application.They make the user interface more attractive, meaningful and easy to understand.",
                                style: TextStyle(fontSize: 15,color: Colors.black),
                              )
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
                              Column(
                                children: [
                                  Image.asset(
                                    "assets/flutter.png",
                                    width: 120,
                                  ),
                                  Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 40,
                                  ),
                                ],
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
                        child: Text('''🖼 Flutter Logo

❤️''',style: TextStyle(fontSize: 19,color: Colors.black),textAlign: TextAlign.center,)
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
