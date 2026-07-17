import 'package:flutter/material.dart';

class array extends StatefulWidget {
  const array({super.key});

  @override
  State<array> createState() => _arrayState();
}

class _arrayState extends State<array> {
  bool isLiked=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: () {
          setState(() {
            isLiked=!isLiked;
          });
        }, icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border,color: isLiked ? Colors.red : Colors.brown))],
        title: Center(child: Text("Arrays",style: TextStyle(fontWeight: FontWeight.bold))),
      ),
      body:
        Padding(
          padding: const EdgeInsets.all(9.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                title("Defination :",Icons.insert_page_break_rounded),
                SizedBox(height:1),
                content("==> Array is a linear data structure that stores elements of the same type in contiguous memory locations.\n==> Each element is accessed using an index, starting from 0."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Stores same type of data\n• Fixed size (in most languages)\n• Index starts from 0\n• Random access is possible (O(1))\n• Stored in contiguous memory"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content("List<int> arr = [1, 2, 3, 4, 5];"),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement : \n   -- Given an array of integers, find the sum of all elements.\n• Input : \n   -- arr = [2, 4, 6, 8]\n• Output : \n   -- 20\n• Explanation : \n    -- Add all elements of the array step by step: 2 + 4 + 6 + 8 = 20"),
                SizedBox(height: 15,),

                Center(
                  child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/arrayPractice");
                    },style:ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                      child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Try Yourself",style: TextStyle(color:Colors.black,fontSize: 25),),
                       )
                  )
                  ),
              ],
            ),
          ),
        )
    );
  }
  Widget title(String title,IconData icon){
    double screenHeight=MediaQuery.of(context).size.height;
    double titleHeight=screenHeight*0.010;
    titleHeight=titleHeight.clamp(20, 30);
    return Row(
      children: [
        Icon(icon),
        SizedBox(width: 10,),
        Text(title,
        style: TextStyle(fontSize: titleHeight,fontWeight: FontWeight.bold),),
      ],
    );
  }
  Widget content(String content){
    double screenHeight=MediaQuery.of(context).size.height;
    double contentHeight=screenHeight*0.010;
    contentHeight=contentHeight.clamp(18, 28);
    return Container(width:double.infinity,decoration: BoxDecoration(color: Colors.grey,boxShadow: [BoxShadow(color: Colors.black,blurRadius: 3)],borderRadius: BorderRadius.circular(18)),
        constraints: BoxConstraints(minHeight: 10),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(content,style: TextStyle(fontSize: contentHeight,color: Colors.black),),
        )
    );
  }
}

