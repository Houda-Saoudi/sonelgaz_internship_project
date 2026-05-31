import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateFF extends StatefulWidget {
  const UpdateFF({
    required this.description,
    required this.status,
    required this.fiche,
    });
    final String description;
    final String status;
    final String fiche;

  @override
  State<UpdateFF> createState() => _UpdateFFState();
}

class _UpdateFFState extends State<UpdateFF> {
  // Declare TextEditingControllers here
 
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();



  @override
  void initState() {
    
    descriptionController.text = widget.description;
    statusController.text = widget.status;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: double.infinity,
            ),
           
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Container(
                  width: 1200.0,
                  height: 450.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      width: 1.5,
                      color: const Color.fromARGB(
                                          255, 250, 130, 26),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Text('Modifier fiche technique',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30.0,
                          
                        ),
                        ),
                      ),
                
                
                
                
                
                     
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                
                       
                
                
                
                
                
                
                
                      Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Center(
                          child: SizedBox(
                            width: 1100.0,
                            child: TextField(
                              controller: descriptionController,
                          onChanged: (value) {
                                          },
                                          decoration: InputDecoration(
                                            labelText: 'Description',
                                            hintText: 'entrer la description',
                                             contentPadding: EdgeInsets.symmetric(
                           vertical: 70.0,
                           horizontal: 20.0,
                                             ),
                                             border: OutlineInputBorder(
                           
                             borderRadius: BorderRadius.all(
                           Radius.circular(15),
                                             )),
                                             enabledBorder: OutlineInputBorder(
                           borderSide: BorderSide(
                            color: Color(0xE7C9C9C9),
                             width: 1,
                             
                          ),
                                             ),
                                             focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: const Color(0xFF060030),
                          ),
                                             ),
                                          ),
                                        ),   
                          ),
                        ),
                      ),
                
                
                
                
                
                
                
                
                      
                        Center(
                          child: SizedBox(
                            width: 1100.0,
                            child: TextField(
                                  
                                    controller: statusController,
                                    decoration: InputDecoration(
                                                labelText: 'Status',
                                                hintText: '(En cours, En attente, Termine)',
                                                 contentPadding: EdgeInsets.symmetric(
                               vertical: 10.0,
                               horizontal: 20.0,
                                                 ),
                                                 border: OutlineInputBorder(
                                 borderRadius: BorderRadius.all(
                               Radius.circular(15),
                                                 )),
                                                 enabledBorder: OutlineInputBorder(
                               borderSide: BorderSide(
                                color: Color(0xE7C9C9C9),
                                 width: 1,
                                 
                              ),
                                                 ),
                                                 focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: const Color(0xFF060030),
                              ),
                                                 ),
                                              ),
                                  ),
                          ),
                        ),
                      
                
                
                
                
                
                
                
                    ],
                  ),
                ),
              ),
            ),
             Center(child: MyButton(color: Color(0xFF060030), title: 'Modifier', 
             onPressed: (){
               
                Navigator.pop(context);
              var collection = FirebaseFirestore.instance.collection('FicheTechnique');
              collection.doc(widget.fiche).update({
                
                'description': descriptionController.text,
                'status': statusController.text,
              }
               
              );
              

             }, colortext: Colors.white)),

          ],
        ),
      ),
    );
  }
}