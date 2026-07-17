import 'package:flutter/material.dart';

class queue extends StatefulWidget {
  const queue({super.key});

  @override
  State<queue> createState() => _queueState();
}

class _queueState extends State<queue> {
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
          title: Center(child: Text("Queue",style: TextStyle(fontWeight: FontWeight.bold),)),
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
                content("==> Queue is a linear data structure that follows the FIFO (First In, First Out) principle.\n==> The first element inserted is the first element to be removed."),
                SizedBox(height:10),

                title("Key Points :",Icons.star_border_purple500),
                SizedBox(height:1),
                content("• Follows FIFO (First In, First Out)\n• Insertion operation is called Enqueue\n• Deletion operation is called Dequeue\n• Elements are inserted at Rear\n• Elements are removed from Front"),
                SizedBox(height:10),

                title("Syntax :",Icons.code),
                SizedBox(height:1),
                content('List<int> queue = [];\nqueue.add(10);\nqueue.removeAt(0);'),
                SizedBox(height:10),

                title("Example :",Icons.lightbulb),
                SizedBox(height:1),
                content("• Problem Statement :\n   -- Insert 10, 20, 30 into the queue and perform one Dequeue operation.\n• Input :\n   -- Enqueue(10), Enqueue(20), Enqueue(30), Dequeue()\n• Output :\n   -- Queue = [20, 30]\n• Explanation :\n   -- 10 is removed first because Queue follows FIFO."),
                SizedBox(height: 15,),

                Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, "/queuePractice");
                    },style:ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Try Yourself",style: TextStyle(color:Colors.black,fontSize: 25,),),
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

