import 'package:flutter/material.dart';

class stack extends StatefulWidget {
  const stack({super.key});

  @override
  State<stack> createState() => _stackState();
}

class _stackState extends State<stack> {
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
          title: Center(child: Text("Stack",style: TextStyle(fontWeight: FontWeight.bold),)),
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
                content("==> Stack is a linear data structure that follows the LIFO (Last In, First Out) principle.\n==> The last element inserted is the first element to be removed."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Follows LIFO (Last In, First Out)\n• Insertion operation is called Push\n• Deletion operation is called Pop\n• Access only from the Top\n• Used in function calls and Undo/Redo operations"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content('List<int> stack = [];\nstack.add(10);\nstack.removeLast();'),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement :\n   -- Push 10, 20, 30 into the stack and perform one Pop operation.\n• Input :\n   -- Push(10), Push(20), Push(30), Pop()\n• Output :\n   -- Stack = [10, 20]\n• Explanation :\n   -- 30 is removed first because Stack follows LIFO."),
                SizedBox(height: 15,),

                Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/stackPractice");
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