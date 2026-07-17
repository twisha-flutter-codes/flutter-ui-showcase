import 'package:flutter/material.dart';

class palindrome extends StatefulWidget {
  const palindrome({super.key});

  @override
  State<palindrome> createState() => _palindromeState();
}

class _palindromeState extends State<palindrome> {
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
          title: Center(child: Text("Palindrome",style: TextStyle(fontWeight: FontWeight.bold),)),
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
                content("==> Palindrome is a word, number, or sequence that remains the same when read from both forward and backward directions.\n==> It can be checked by comparing the original value with its reverse."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Same value from left to right and right to left\n• Can be checked using reverse method or two pointer approach\n• Works with both strings and numbers\n• Common examples: 121, madam, level\n• Used in string processing and data validation"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content('String text = "madam";\nString reverse = text.split("").reversed.join("");\n\nif(text == reverse){\n  print("Palindrome");\n}'),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement :\n   -- Check whether the given string is palindrome or not.\n• Input :\n   -- String = madam\n• Output :\n   -- Palindrome\n• Explanation :\n   -- The string is the same when read from both directions."),
                SizedBox(height: 15,),

                Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/palindromePractice");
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

