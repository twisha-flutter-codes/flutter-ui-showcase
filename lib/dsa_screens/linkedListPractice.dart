import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class linkedListPractice extends StatefulWidget {
  const linkedListPractice({super.key});

  @override
  State<linkedListPractice> createState() => _linkedListPracticeState();
}

class _linkedListPracticeState extends State<linkedListPractice> {
  TextEditingController inputController=TextEditingController();
  String output=" ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Linked List Practice"),backgroundColor: Colors.deepPurple,),
      body:
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              problemCard(),
              SizedBox(height: 25,),
              inputCard(),
              SizedBox(height: 15,),
              submitButton(),
              SizedBox(height: 25,),
              outputCard()
            ],
          ),
        ),
      ),
    );
  }





  Widget problemCard(){
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: Colors.black,blurRadius: 10)]),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(decoration: BoxDecoration(color: Colors.deepPurple,borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.code_off,color: Colors.white,),
                          )),
                      SizedBox(width: 10),
                      Text("Problem Statement",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold))
                    ],
                  ),
                  SizedBox(height: 10,),
                  Text("Given a linked list, insert elements and display all nodes of the linked list.", maxLines: 2,style: TextStyle(color: Colors.black),),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Icon(Icons.list,color: Colors.deepPurple,),
                      SizedBox(width: 10),
                      Text("Your Task:",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold))
                    ],
                  ),
                  SizedBox(height: 8,),
                  Text("Enter linked list elements and click on Submit to create and display the linked list.", maxLines: 2,style: TextStyle(color: Colors.black),)
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset("assets/icons/code.webp",height: 100,width: 100,),
            )
          ],
        ),
      ),
    );
  }




  Widget inputCard(){
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: Colors.black,blurRadius: 10)]),
      child: Padding(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(decoration: BoxDecoration(color: Colors.deepPurple,borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.keyboard_alt_outlined,color: Colors.white),
                    )),
                SizedBox(width: 10,),
                Text("Input",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(height: 15,),
            Text("Enter linked list elements separated by space",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              style: TextStyle(color:  Colors.black),
              controller: inputController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[\s+0-9 ]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 10 20 30 40',
                  prefixIconColor: Colors.deepPurple,
                  hintStyle: TextStyle(color: Colors.grey)
              ),
            )
          ],
        ),
      ),
    );
  }




  Widget submitButton(){
    return Center(
      child: ElevatedButton(
        onPressed: () {  createList(); },
        style:  ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple,fixedSize: Size.fromWidth(180)),
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.play_arrow,color: Colors.white),
              Text("  Submit",style: TextStyle(color: Colors.white))
            ],
          ),
        ),
      ),
    );
  }

  void createList(){
    String input=inputController.text.trim();
    if(input.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter Linked list elements"),backgroundColor: Colors.red));
      return;
    }
    List<int> list=input.split(RegExp(r"\s+")).map(int.parse).toList();
    setState(() {
      output="Linked List : ${list.join(" --> ") + " --> NULL"}";
    });
  }




  Widget outputCard(){
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10),boxShadow: [BoxShadow(color: Colors.black,blurRadius: 10)]),
      child: Padding(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(decoration: BoxDecoration(color: Colors.green,borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.output_outlined,color: Colors.white),
                    )),
                SizedBox(width: 10,),
                Text("Output",style: TextStyle(color: Colors.green),)
              ],
            ),
            SizedBox(height: 15,),
            Text("Your result will appear here",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 10,),
            Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.black),borderRadius: BorderRadius.circular(10)),
              height: 50,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned(left: 12,top: 2,bottom: 2,
                      child: Icon(Icons.output_outlined,color: Colors.grey,)),
                  Center(
                      child: Text(
                          output.trim().isEmpty ? "Output will be shown here" : output,
                          style: TextStyle(color: output.trim().isEmpty ? Colors.grey : Colors.black,fontSize: 15)))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

