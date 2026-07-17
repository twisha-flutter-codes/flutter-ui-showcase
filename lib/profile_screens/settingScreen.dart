import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ThemeProvider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider =
    Provider.of<ThemeProvider>(context);

    return Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          title: const Text("Settings"),
          centerTitle: true,
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.black,
        ),

        body:
        ListView(children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Appearance",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,color: Colors.black
                          ,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Customize the look and feel of your app",
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                Card( elevation: 6,
                  child:
                  SwitchListTile(
                    secondary:  Icon(Icons.dark_mode,color: Colors.orange,),
                    title: Text("Dark Mode"),
                    subtitle:  Text(
                      "Enable dark theme for better viewing experience",
                    ),
                    value: themeProvider.isDark,
                    onChanged: (value) {
                      themeProvider.toggleTheme(value);
                    },
                  ),
                ),
                SizedBox(height: 5,),
                Card( elevation: 6 ,
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: [
                            Icon(Icons.privacy_tip_outlined,color: Colors.orange,),
                            SizedBox(width: 10),
                            Text(
                              "Privacy Policy",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 15),

                        Text("• This application is developed for learning purposes."),
                        Text("• No personal information is collected or stored."),
                        Text("• User data is not shared with third parties."),
                        Text("• The app does not use external tracking services."),
                        Text("• All content is intended for educational use only."),
                        Text("• User privacy and security are respected."),
                        Text("• Future updates may improve app functionality."),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),

                  child:
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info,color: Colors.orange,),SizedBox(width: 20),
                            Text("App Version",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                          ],
                        ),
                        SizedBox(height: 15),

                        Text("Version : 1.0.0"),
                        Text("Built with Flutter"),
                        Text("UI Showcase Project"),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 5,),

                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),

                  child:
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: [
                            Icon(Icons.help_outline,color: Colors.orange,),SizedBox(width: 10,),
                            Text("Help  & Support",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),


                          ],

                        ),
                        SizedBox(height: 15),

                        Text("• Frequently Asked Questions"),
                        Text("• Contact Support Team"),
                        Text("• Report Issues and Bugs"),
                        Text("• Send Feedback"),
                        Text("• Get Technical Assistance"),
                      ],
                    ),
                  ) ,


                )
              ]
          ),
        ]
        )
    );

  }
}