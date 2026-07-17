import 'package:flutter/material.dart';

class recursion extends StatefulWidget {
  const recursion({super.key});

  @override
  State<recursion> createState() => _recursionState();
}

class _recursionState extends State<recursion> {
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
          title: Center(child: Text("Recursion",style: TextStyle(fontWeight: FontWeight.bold),)),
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
                content("==> Recursion is a technique where a function calls itself to solve a smaller part of the same problem.\n==> It continues until a base condition is reached."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Function calls itself repeatedly\n• Requires a base condition to stop execution\n• Breaks a complex problem into smaller problems\n• Uses stack memory for function calls\n• Used in factorial, Fibonacci, tree traversal and searching algorithms"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content('void count(int n){\n  if(n == 0){\n    return;\n  }\n  print(n);\n  count(n - 1);\n}'),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement :\n   -- Print numbers from 5 to 1 using recursion.\n• Input :\n   -- count(5)\n• Output :\n   -- 5 4 3 2 1\n• Explanation :\n   -- Function calls itself with a smaller value until base condition is reached."),
                SizedBox(height: 15,),

                Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/recursionPractice");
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
    return Container(width:double.infinity,decoration: BoxDecoration(color:Colors.grey,boxShadow: [BoxShadow(color: Colors.black,blurRadius: 3)],borderRadius: BorderRadius.circular(18)),
        constraints: BoxConstraints(minHeight: 10),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(content,style: TextStyle(fontSize: contentHeight,color: Colors.black),),
        )
    );
  }
}

