import 'package:flutter/material.dart';

class flutter extends StatefulWidget {
  const flutter({super.key});

  @override
  State<flutter> createState() => _flutterState();
}

class _flutterState extends State<flutter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.black,
          title: Center(child: Text("Flutter Topics")),

        ),
        body:
        ListView(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/introduction');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(color: Colors.indigo)
                ),
                child: ListTile(
                  title: Text("Introduction",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Learn Flutter basics and app structure"),
                  leading: Icon(Icons.school,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
            
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/widgets');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(color: Colors.indigo)
                ),
                child: ListTile(
                  title: Text("Widgets",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Understand Flutter's building blocks"),
                  leading: Icon(Icons.widgets,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),

            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/layout');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Layout Widgets",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Create responsive UI using Row, Column and more"),
                  leading: Icon(Icons.view_agenda,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
            
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/list');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("List Widgets",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Display multiple items efficiently"),
                  leading: Icon(Icons.list,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            )
            
            
            ,InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/form');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Form & Input",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Take user input using text fields and forms"),
                  leading: Icon(Icons.edit,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            )
            
            
            ,InkWell(onTap: () {
              Navigator.pushNamed(context, '/navigation');
            },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Navigation",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Move between different screens"),
                  leading: Icon(Icons.navigation,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            )
            
            ,InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/cards');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Cards & Containers",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Design beautiful UI sections and components"),
                  leading: Icon(Icons.crop_square,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            )
            
            ,InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/images');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Images & Icons",style: TextStyle(fontWeight: FontWeight.bold),),
                  subtitle: Text("Add visual elements to your app"),
                  leading: Icon(Icons.image,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            )
            
            ,InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/buttons');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.indigo,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  title: Text("Buttons & Interactions",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Handle user actions with different buttons"),
                  leading: Icon(Icons.touch_app,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
            
            
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/stackWidget');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(color: Colors.indigo)
                ),
                child: ListTile(
                  title: Text("Stack Widget",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Place widgets on top of each other"),
                  leading: Icon(Icons.layers,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
            
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/gridview');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(color: Colors.indigo)
                ),
                child: ListTile(
                  title: Text("GridView",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Display items in a grid layout"),
                  leading: Icon(Icons.grid_view,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
            
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/themes');
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(color: Colors.indigo)
                ),
                child: ListTile(
                  title: Text("Themes & Styling",style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Customize colors, fonts and app design"),
                  leading: Icon(Icons.palette,color: Colors.indigo,),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
              
                ),
              ),
            ),
          ],
        )
    );
  }
}
