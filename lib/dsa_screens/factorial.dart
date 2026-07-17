import 'package:flutter/material.dart';

class factorial extends StatefulWidget {
  const factorial({super.key});

  @override
  State<factorial> createState() => _factorialState();
}

class _factorialState extends State<factorial> {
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
          title: Center(child: Text("Factorial",style: TextStyle(fontWeight: FontWeight.bold),)),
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
                content("==> Factorial is a mathematical operation that multiplies all positive integers from 1 to a given number.\n==> It is represented by n! and can be calculated using loops or recursion."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Factorial of n is written as n!\n• Formula: n! = n × (n-1) × (n-2) × ... × 1\n• Factorial of 0 is always 1\n• Can be implemented using iteration and recursion\n• Used in permutations and combinations"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content('int factorial(int n){\n  if(n == 0){\n    return 1;\n  }\n  return n * factorial(n - 1);\n}'),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement :\n   -- Find factorial of number 5.\n• Input :\n   -- n = 5\n• Output :\n   -- 5! = 120\n• Explanation :\n   -- 5 × 4 × 3 × 2 × 1 = 120"),
                SizedBox(height: 15,),

                Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/factorialPractice");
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
