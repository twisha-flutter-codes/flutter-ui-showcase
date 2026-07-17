import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class feedbackScreen extends StatefulWidget {
  const feedbackScreen({super.key});


  @override
  State<feedbackScreen> createState() => _feedbackScreenState();
}

class _feedbackScreenState extends State<feedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController messageController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feedback"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.black,
      ),

      backgroundColor: Colors.grey.shade100,

      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child:
                  Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: const [
                          Icon(
                            Icons.feedback,
                            color: Colors.indigo,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Share Your Feedback",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "We value your feedback and suggestions.",
                      ),

                      const SizedBox(height: 25),

                      TextFormField(
                          controller: nameController,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z ]'),
                            ),
                          ],
                          decoration: InputDecoration(
                            labelText: "Name",
                            prefixIcon: const Icon(Icons.person),
                            border: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                          ),
                          validator: (value){
                            if(value==null  || value.trim().isEmpty){
                              return "Please Enter Your Name!";
                            }
                            return null;

                          }
                      ),

                      const SizedBox(height: 15),

                      TextFormField(

                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: const Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(12),
                          ),

                        ), validator: (value) {

                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your email";
                        }

                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return "Enter a valid email";
                        }

                        return null;
                      },
                      ),



                      const SizedBox(height: 15),

                      TextFormField(
                        controller: messageController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          labelText: "Message",alignLabelWithHint: true,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(bottom:70),
                            child: const Icon(Icons.message),
                          ),
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(12),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your message";
                          }
                          return null;
                        },

                      ),




                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding:
                            const EdgeInsets.symmetric(
                              vertical: 15,
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Feedback Submitted Successfully",
                                  ),
                                ),
                              );
                              _formKey.currentState!.reset();
                              nameController.clear();
                              emailController.clear();
                              messageController.clear();
                            }
                          },

                          icon: const Icon(Icons.send),
                          label: const Text(
                            "Submit Feedback",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

        ],
      ),


    );
  }
}

