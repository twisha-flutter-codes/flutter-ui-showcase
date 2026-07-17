import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class queuePractice extends StatefulWidget {
  const queuePractice({super.key});

  @override
  State<queuePractice> createState() => _queuePracticeState();
}

class _queuePracticeState extends State<queuePractice> {
  TextEditingController inputController=TextEditingController();
  TextEditingController pushController=TextEditingController();
  String output=" ";
  List<int> queueList = [];
  String lastInput = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Queue Practice"),backgroundColor: Colors.deepPurple,),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  pushButton(),
                  SizedBox(width: 25,),
                  popButton()
                ],
              ),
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
                  Text("Given a queue, perform enqueue and dequeue operations and display the final queue elements.", maxLines: 2,style: TextStyle(color: Colors.black),),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Icon(Icons.list,color: Colors.deepPurple,),
                      SizedBox(width: 10),
                      Text("Your Task:",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold))
                    ],
                  ),
                  SizedBox(height: 8,),
                  Text("Enter queue elements and click on Submit to perform queue operations.", maxLines: 2,style: TextStyle(color: Colors.black),)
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
            Text("Enter queue elements separated by space",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              controller: inputController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[\s+0-9 ]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 10 20 30 40',
                  prefixIconColor: Colors.deepPurple,
                  hintStyle: TextStyle(color: Colors.grey)
              ),
            ),
            SizedBox(height:15),
            Text("Enter push element",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              style: TextStyle(color:  Colors.black),
              controller: pushController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[\s+0-9 ]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 50',
                  prefixIconColor: Colors.deepPurple,
                  hintStyle: TextStyle(color: Colors.grey)
              ),
            )
          ],
        ),
      ),
    );
  }



  Widget pushButton(){
    return Center(
      child: ElevatedButton(
        onPressed: () {  pushElement(); },
        style:  ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple,fixedSize: Size.fromWidth(150)),
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.play_arrow,color: Colors.white),
              Text("  Push",style: TextStyle(color: Colors.white))
            ],
          ),
        ),
      ),
    );
  }
  void pushElement(){
    String input=inputController.text.trim();
    String pushElement=pushController.text.trim();
    if(input.isEmpty || pushElement.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all fields"),backgroundColor: Colors.red));
      return;
    }
    queueList=input.split(RegExp(r"\s+")).map(int.parse).toList();
    List<int> valuesPush=pushElement.split(RegExp(r"\s+")).map(int.parse).toList();
    queueList.addAll(valuesPush);
    setState(() {
      output="Top --> ${queueList}";
    });
  }


  Widget popButton(){
    return Center(
      child: ElevatedButton(
        onPressed: () {  popElement(); },
        style:  ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple,fixedSize: Size.fromWidth(150)),
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.play_arrow,color: Colors.white),
              Text("  Pop",style: TextStyle(color: Colors.white))
            ],
          ),
        ),
      ),
    );
  }
  void popElement(){
    String input=inputController.text.trim();
    if(input.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter array elements"),backgroundColor: Colors.red));
      return;
    }
    if (input != lastInput) {
      queueList = input.split(RegExp(r'\s+')).map(int.parse).toList();
      lastInput=input;
    }
    if(queueList.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("List is Empty"),backgroundColor: Colors.red));
      return;
    }
    queueList.removeAt(0);
    setState(() {
      output="Top --> ${queueList}";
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
