import 'package:flutter/material.dart';
import 'navigation.dart';
import 'profile_screens/AboutScreen.dart';
import 'profile_screens/settingScreen.dart';
import 'profile_screens/widgetScreen.dart';
import 'profile_screens/feedbackScreen.dart';

class profile extends StatelessWidget {
  profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white38,
      appBar: AppBar(
        title:  Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.black,
      ),
      body:ListView(
          children:[ Padding(
            padding:  EdgeInsets.all(20),
            child: Column(
              children: [

                SizedBox(height: 20),


                CircleAvatar(
                  radius:45,
                  backgroundColor: Colors.black,
                  backgroundImage: AssetImage(
                    'assets/icons/profile.png',
                  ),
                ),

                SizedBox(height: 15),

                // Name
                Text(
                  "Twisha Parmar",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),

                // Role
                Text(
                  "Flutter Learner",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 10),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.email_outlined, size: 18),
                    SizedBox(width: 5),
                    Text("twisha@gmail.com"),
                  ],
                ),

                SizedBox(height: 5),

                // Address
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_outlined, size: 18),
                    SizedBox(width: 5),
                    Text("Ahmedabad, Gujarat"),
                  ],
                ),

                SizedBox(height: 20),

                // Edit Profile Button
                SizedBox(
                  width: 200,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {},
                    icon:  Icon(Icons.edit),
                    label:  Text("Edit Profile"),

                  ),
                ),

                SizedBox(height: 25),


                Card(elevation:5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [

                      ListTile(
                        leading:  Icon(Icons.home),
                        title:  Text("Home"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>navigation()));
                        },
                      ),

                      Divider(height: 5),

                      ListTile(


                        leading:  Icon(Icons.widgets),
                        title:  Text("Widgets Used"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>widgetScreen()));
                        },
                      ),

                      Divider(height: 5),

                      ListTile(
                        leading:  Icon(Icons.favorite_rounded),
                        title:  Text("Favorites"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {},
                      ),

                      Divider(height: 5),

                      ListTile(
                        leading:  Icon(Icons.settings),
                        title:  Text("Settings"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {
                          Navigator.push(context,MaterialPageRoute(builder: (context) => SettingsScreen()));
                        },
                      ),

                      Divider(height: 5),

                      ListTile(
                        leading:  Icon(Icons.info),
                        title:  Text("About Us"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Aboutscreen()));
                        },
                      ),

                      Divider(height: 5),

                      ListTile(
                        leading:  Icon(Icons.feedback),
                        title:  Text("Feedback"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>feedbackScreen()));

                        },
                      ),

                      Divider(height: 5),

                      ListTile(
                        leading:  Icon(Icons.logout),
                        title:  Text("Logout"),
                        trailing:  Icon(Icons.arrow_forward_ios,size: 16),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ]
      ),
    );
  }
}