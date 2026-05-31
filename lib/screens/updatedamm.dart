import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Updatedamm extends StatefulWidget {
  const Updatedamm({
    
    required this.description,
    required this.critere,
    required this.appel,
    });
    final String critere;
    final String description;
    final String appel;

  @override
  State<Updatedamm> createState() => _UpdatedammState();
}

class _UpdatedammState extends State<Updatedamm> {
  // Declare TextEditingControllers here
 
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController critereController = TextEditingController();
  final TextEditingController descriptionaffController = TextEditingController();



  @override
  void initState() {
   
    descriptionController.text = widget.description;
    critereController.text = widget.critere;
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
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(  
              ),
            ),
            Center(
              child: Container(
                width: 1200.0,
                height: 390.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.5,
                    color: const Color.fromARGB(255, 250, 130, 26),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ), 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Text('Modifier affaire',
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
                                          hintText: 'Entrer la description d\'offre',
                                           contentPadding: EdgeInsets.symmetric(
                         vertical: 40.0,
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






















                     Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Center(
                        child: SizedBox(
                          width: 1100.0,
                          child: TextField(
                             controller: critereController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Critéres de sélection',
                                          hintText: 'Entrer les critéres voulu pour le entreprises.',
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
                    ),

                    







                  ],
                ),
              ),
            ),
             Center(child: MyButton(color: Color(0xFF060030), title: 'Modifier', 
             onPressed: (){
               
                Navigator.pop(context);
              var collection = FirebaseFirestore.instance.collection('AvisAppelOffre');
              collection.doc(widget.appel).update({
                'description': descriptionController.text,
                'critere': critereController.text,
              }
               
              );
              

             }, colortext: Colors.white)),

          ],
        ),
      ),
    );
  }
}