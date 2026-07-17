import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class searchPractice extends StatefulWidget {
  const searchPractice({super.key});

  @override
  State<searchPractice> createState() => _searchPracticeState();
}

class _searchPracticeState extends State<searchPractice> {
  TextEditingController inputController=TextEditingController();
  TextEditingController searchController=TextEditingController();
  String output=" ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Searching Practice"),backgroundColor: Colors.deepPurple,),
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
                  Text("Given an array of integers, search for a specific element and find its position.", maxLines: 2,style: TextStyle(color: Colors.black),),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Icon(Icons.list,color: Colors.deepPurple,),
                      SizedBox(width: 10),
                      Text("Your Task:",style: TextStyle(color: Colors.deepPurple,fontWeight: FontWeight.bold))
                    ],
                  ),
                  SizedBox(height: 8,),
                  Text("Enter array elements and search value, then click on Submit to find the element.", maxLines: 2,style: TextStyle(color: Colors.black),)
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
            Text("Enter array elements separated by space",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              style: TextStyle(color:  Colors.black),
              controller: inputController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[\s+0-9 ]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 10 20 30 40 ',
                  prefixIconColor: Colors.deepPurple,
                  hintStyle: TextStyle(color: Colors.grey)
              ),
            ),
            SizedBox(height: 15,),
            Text("Enter search element",style: TextStyle(color: Colors.black54),),
            SizedBox(height: 15,),
            TextField(
              controller: searchController,
              inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
              decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: Icon(Icons.format_list_numbered_sharp),
                  hintText: 'e.g. 30 ',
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
        onPressed: () {  searchElement(); },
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
  void searchElement(){
    String input=inputController.text.trim();
    String search=searchController.text.trim();
    if(input.isEmpty || search.isEmpty){
      setState(() {
        output="";
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter all fields"),backgroundColor: Colors.red));
      return;
    }
    List array=input.split(RegExp(r"\s+")).map(int.parse).toList();
    int index=array.indexOf(int.parse(search));
    setState(() {
      output=
        index == -1 ? "Element not Found" : "Element fount at index number: ${index+1}";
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
