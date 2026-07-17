import 'package:flutter/material.dart';
class widgetScreen extends StatefulWidget {
  const widgetScreen({super.key});

  @override
  State<widgetScreen> createState() => _widgetScreenState();
}

class _widgetScreenState extends State<widgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text("Widget Used"),
          centerTitle: true,
          foregroundColor: Colors.black,
        ),



        body:

        ListView(

          children: [
            Column(

              children: [

                Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("StatelessWidget"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("StatefulWidget"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("MaterialApp"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Scaffold"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("AppBar"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Drawer"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("BottomNavigationBar"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Container"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Padding"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("SizedBox"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Center"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Column"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("CaRowrd"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Expanded"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("ListView"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("GridView"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Flexible"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Stack"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Text"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Icon"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("IconButton"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("InkWell"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("CircleAvatar"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Card"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Divider"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("SingleChildScrollView"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("GestureDetector"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("ElevatedButton"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Form"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("TextFormField"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("TextField"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("SwitchListTile"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("SnackBar"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Image"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("Builder"),

                  ),
                ),Card( shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12),side: BorderSide(color:   Theme.of(context).colorScheme.primary)),
                  child:
                  ListTile(

                    leading: Icon(Icons.download_done_rounded),
                    title: Text("ChangeNotifierProvider"),

                  ),
                ),


              ],
            )
          ],
        )

    );
  }
}
