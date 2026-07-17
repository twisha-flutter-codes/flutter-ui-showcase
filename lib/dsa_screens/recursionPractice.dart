import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class recursionPractice extends StatefulWidget {
  const recursionPractice({super.key});

  @override
  State<recursionPractice> createState() => _recursionPracticeState();
}

class _recursionPracticeState extends State<recursionPractice> {
  TextEditingController inputController=TextEditingController();
  String output=" ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recursion Practice"),backgroundColor: Colors.deepPurple,),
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
                  Text("Given a number, solve the problem using recursion and display the final result.", maxLines: 2,style: TextStyle(color: Colors.black),),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Icon(Icons.list,color: Colors.deepPurple,),
                      SizedBox(width: 10),
                      Text("Your Task:",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold))
                    ],
                  ),
                  SizedBox(height: 8,),
                  Text("Enter a number and click on Submit to perform the recursive operation.", maxLines: 2,style: TextStyle(color: Colors.black),)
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
            Text("Enter a value for fibonacci series",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              style: TextStyle(color:  Colors.black),
              controller: inputController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 5',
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
        onPressed: () {  recursion(); },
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
  void recursion(){
    String input=inputController.text.trim();
    if(input.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter element"),backgroundColor: Colors.red));
      return;
    }
    int n=int.parse(input);
    if(n>25){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter a number less than or equal to 25")));
      return;
    }
    int fibonacci(int n){
      if(n==0) return 0;
      if(n==1) return 1;
      return fibonacci(n-1)+fibonacci(n-2);
    }
    List<int> list=[];
    for(int i=0;i<n;i++){
      list.add(fibonacci(i));
    }
    setState(() {
      output=
      n==0 ? "Enter Valid Number" : "Fibonacci Series: ${list.join(" ")} ";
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
