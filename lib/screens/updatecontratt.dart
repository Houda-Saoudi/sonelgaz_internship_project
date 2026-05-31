import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';




import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:html' as html;

class Updatecontratt extends StatefulWidget {
 const Updatecontratt({
    required this.entreprise,
    required this.description,
    required this.contrat,
    });
    final String entreprise;
    final String description;
    final String contrat;

  @override
  State<Updatecontratt> createState() => _UpdatecontrattState();
}

class _UpdatecontrattState extends State<Updatecontratt> {
  // Declare TextEditingControllers here
 
  final TextEditingController entrepriseController= TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();


   Future<void> generateAndSavePdf({
    required String id,
    required String entreprise,
    required String description,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Contrat',
                  style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
             pw.Text('id: $id'),
            pw.Text('Entreprise: $entreprise'),
            pw.Text('Description: $description'),
            ],
          );
        },
      ),
    );

    // Save the PDF to bytes
  final bytes = await pdf.save();


  // Web download
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..setAttribute('download', 'contrat_$id.pdf')
    ..click();
  html.Url.revokeObjectUrl(url);
   
  }
  @override
  void initState() {
   entrepriseController.text = widget.entreprise;
   descriptionController.text = widget.description;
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
                height: 500.0,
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
                             controller: entrepriseController,
                        onChanged: (value) {
                                        },
                                        decoration: InputDecoration(
                                          labelText: 'Entreprise',
                                          hintText: 'Entrer le nom de l\'entreprise',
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








                    
                     







                  ],
                ),
              ),
            ),
             Center(child: Row(
               children: [
                 MyButton(color: Color(0xFF060030), title: 'Modifier', 
                 onPressed: (){
                   
                    Navigator.pop(context);
                  var collection = FirebaseFirestore.instance.collection('Contrat');
                  collection.doc(widget.contrat).update({
                    'entreprise': entrepriseController.text,
                    'description': descriptionController.text,
                   
                  }
                   
                  );
                  
                 
                 }, colortext: Colors.white),
              
             
             
              ],
             ),
             ),

          ],
        ),
      ),
    );
  }
}