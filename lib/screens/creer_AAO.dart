import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';



class CreerAao extends StatefulWidget {
  const CreerAao({super.key});
  static const pageRoute = 'aao_page';

  @override
  State<CreerAao> createState() => _CreerAaoState();
}

class _CreerAaoState extends State<CreerAao> {
  
  final TextEditingController idController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController critereController = TextEditingController();
 

  @override
  void initState() {
    super.initState();
    _fetchNextId();
     // Fetch the next available ID when screen loads
  }


  Future<void> _fetchNextId() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('AvisAppelOffre')
      .orderBy('id', descending: true)
      .limit(1)
      .get();

  int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['id'] + 1 : 1;

  setState(() {
    idController.text = nextId.toString();
  });
  }



  void _saveAffaire() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
     int newId = int.parse(idController.text); 

     await db.collection('AvisAppelOffre').add({
      'id': newId, // Save the auto-incremented ID
      'description': descriptionController.text,
      'critere': critereController.text,
    });
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Contrat ajoutée avec succés")),
    );

    // Clear fields for the next entry
    idController.clear();
    descriptionController.clear();
    critereController.clear();

    _fetchNextId();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
       appBar: AppBar(
        toolbarHeight: 60.0,

        leading: IconButton(onPressed: (){
          Navigator.pushNamed(context, DamPage.pageRoute);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 32.0,
        color: Colors.white,),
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
                  height: 600.0,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 1.5, color: const Color.fromARGB(255, 250, 130, 26),),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(30.0),
                        child: Text('Nouvel appel',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30.0)),
                      ),
                
                      /// Type Field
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
                                contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(15)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xE7C9C9C9), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF060030)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                
                      /// Titre Field
                      _buildTextField(descriptionController, 'Description', 'Entrer la description d\'offre', minLines: 4),
                
                      /// Description Field
                      _buildTextField(critereController, 'Critéres de sélection', 'Entrer les critéres voulu pour le entreprises.'),
                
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
  Widget _buildTextField(TextEditingController controller, String label, String hint, {int minLines = 1}) {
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
              contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
              border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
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
 