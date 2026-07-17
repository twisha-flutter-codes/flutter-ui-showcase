import 'package:flutter/material.dart';

class dsa extends StatefulWidget {
  const dsa({super.key});

  @override
  State<dsa> createState() => _dsaState();
}

class _dsaState extends State<dsa> {
  @override
  Widget build(BuildContext context) {
    double screenSize=MediaQuery.of(context).size.height;
    double screenWidth=MediaQuery.of(context).size.width;
    double cardHeight=screenSize*0.019;
    cardHeight=cardHeight.clamp(120, 180);
    double textSize=screenWidth*0.020;
    textSize=textSize.clamp(22, 28);
    double subTextSize=screenWidth*0.020;
    subTextSize=subTextSize.clamp(14, 18);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.black,
        title: Center(child: Text("DSA Topics")),
      ),
      body:
      Padding(
        padding: const EdgeInsets.all(9.0),
        child: Column(
            children: [

              /////////////--------list----------------/////////
              Align(alignment: AlignmentGeometry.centerStart,
              child: Text("Topics",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),)),
              SizedBox(height: 10,),
              Expanded(
                child: ListView(
                  children: [
                    listCard(icon: Icons.data_array_outlined, title: "Arrays", subTitle: "Learn arrays and solve problems", color: Colors.blue,onTap:(){Navigator.pushNamed(context, '/array');}),
                    listCard(icon: Icons.sort_by_alpha, title: "Strings", subTitle: "Work with Strings Algorithms", color: Colors.green,onTap :(){ Navigator.pushNamed(context, '/string');}),
                    listCard(icon: Icons.link_outlined, title: "Linked List", subTitle: "Understand linked list concepts", color: Colors.deepOrange,onTap :(){ Navigator.pushNamed(context, '/linkedList');}),
                    listCard(icon: Icons.download, title: "Stack", subTitle: "Learn LIFO principle and solve problems", color: Colors.purple,onTap :(){ Navigator.pushNamed(context, '/stack');}),
                    listCard(icon: Icons.queue_play_next, title: "Queue", subTitle: "Learn FIFO principle and solve problems", color: Colors.blueGrey,onTap :(){ Navigator.pushNamed(context, '/queue');}),
                    listCard(icon: Icons.manage_search_sharp, title: "Searching", subTitle: "Learn searching algorithms", color: Colors.yellow,onTap :(){ Navigator.pushNamed(context, '/search');}),
                    listCard(icon: Icons.sort_sharp, title: "Sorting", subTitle: "Learn sorting algorithms", color: Colors.blueAccent,onTap :(){ Navigator.pushNamed(context, '/sort');}),
                    listCard(icon: Icons.priority_high, title: "Factorial", subTitle: "Learn factorial problems", color: Colors.deepPurpleAccent,onTap :(){ Navigator.pushNamed(context, '/factorial');}),
                    listCard(icon: Icons.loop, title: "Recursion", subTitle: "Learn recursion concepts", color: Colors.cyan,onTap :(){ Navigator.pushNamed(context, '/recursion');}),
                    listCard(icon: Icons.compare_arrows, title: "Palindrome", subTitle: "Learn palindrome problems", color: Colors.brown,onTap :(){ Navigator.pushNamed(context, '/palindrome');}),
                  ],
                ),
              )
            ],
          ),
      ),
    );
  }

  //////////----------listCard---------------//////////
 Widget listCard({required IconData icon, required String title, required String subTitle, required Color color,required VoidCallback onTap}){
    double screenSize=MediaQuery.of(context).size.height;
    double screenWidth=MediaQuery.of(context).size.width;
    double titleHeight=screenSize*0.015;
    double subtitleHeight=screenSize*0.020;
    double iconContainerWidth=screenWidth*0.020;
    double iconContainerHeight=screenSize*0.020;
    double listContainerHeight=screenSize*0.020;
    titleHeight=titleHeight.clamp(20, 40);
    subtitleHeight=subtitleHeight.clamp(10, 30);
    iconContainerWidth=iconContainerWidth.clamp(60, 80);
    iconContainerHeight=iconContainerHeight.clamp(60, 80);
    listContainerHeight=listContainerHeight.clamp(100,190);

    return InkWell(
      onTap: onTap,
      child: Container(
        height: listContainerHeight,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey),borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children:[
              Container(
                  height: iconContainerHeight,width :iconContainerWidth,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: color),
                  child: Icon(icon)
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: titleHeight),),
                    Text(subTitle,style: TextStyle(fontSize: subtitleHeight),maxLines: 3,)
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_outlined),
            ],
          ),
        )
      ),
    );
 }
}
