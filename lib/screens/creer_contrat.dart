import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'district_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:html' as html;

class CreerContrat extends StatefulWidget {
  const CreerContrat({super.key});
  static const String pageRoute = 'creer_contrat';

  @override
  State<CreerContrat> createState() => _CreerContratState();
}

class _CreerContratState extends State<CreerContrat> {
  // Declare TextEditingControllers
  final TextEditingController entrepriseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchNextId(); // Fetch the next available ID when screen loads
  }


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
              pw.Text('Informations du formulaire',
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

  Future<void> _fetchNextId() async {
    FirebaseFirestore db = FirebaseFirestore.instance;

    QuerySnapshot snapshot = await db
        .collection('Contrat')
        .orderBy('id', descending: true)
        .limit(1)
        .get();

    int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['id'] + 1 : 1;

    setState(() {
      idController.text = nextId.toString();
    });
  }

  /// Save new Affaire with auto-incremented ID
  void _saveAffaire() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    int newId = int.parse(idController.text); // Get the new incremented ID

    await db.collection('Contrat').add({
      'id': newId, // Save the auto-incremented ID
      'entreprise': entrepriseController.text,
      'description': descriptionController.text,
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Contrat ajoutée avec succés")),
    );

    // Clear fields for the next entry
    entrepriseController.clear();
    descriptionController.clear();

    _fetchNextId(); // Get the next available ID
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,

        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, DamPage.pageRoute);
          },
          icon: Icon(Icons.arrow_back),
          iconSize: 32.0,
          color: Colors.white,
        ),
        title: Text(
          'DAM',
          style: TextStyle(
            fontSize: 27.0,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF060030),
        // Color.fromARGB(231, 197, 197, 197),
        // const Color.fromARGB(255, 250, 130, 26),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: double.infinity),

            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child: Container(
                  width: 1200.0,
                  height: 610.0,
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
                      const Padding(
                        padding: EdgeInsets.all(30.0),
                        child: Text('Nouveau contrat',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 30.0)),
                      ),

                      /// Auto-incremented ID field (Hidden)
                      Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Center(
                          child: SizedBox(
                            width: 1100.0,
                            child: TextField(
                              controller: idController,
                              readOnly: true, // Make ID field read-only
                              decoration: const InputDecoration(
                                labelText: 'ID (Auto-incremented)',
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 10.0, horizontal: 20.0),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(15)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0xE7C9C9C9), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xFF060030)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// Type Field
                      _buildTextField(entrepriseController, 'Entreprise',
                          'Entrer le nom de l\'entreprise'),

                      /// Description Field
                      _buildTextField(descriptionController, 'Description',
                          'Entrer la description',
                          minLines: 4),

                      /// Status Field
                    ],
                  ),
                ),
              ),
            ),

            /// Save Button
            
              
                Center(
                  child: MyButton(
                    color: const Color(0xFF060030),
                    title: 'Sauvegarder',
                    onPressed: () {
                      _saveAffaire();
                      Navigator.pushNamed(context, DamPage.pageRoute);
                    },
                    colortext: Colors.white,
                  ),
                ),
              
            
          ],
        ),
      ),
    );
  }

  /// Helper Method to Build Text Fields
  Widget _buildTextField(
      TextEditingController controller, String label, String hint,
      {int minLines = 1}) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Center(
        child: SizedBox(
          width: 1100.0,
          child: TextField(
            controller: controller,
            minLines: minLines,
            maxLines: minLines,
            decoration: InputDecoration(
              labelText: label,
              hintText: hint,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
              border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xE7C9C9C9), width: 1),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF060030)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
