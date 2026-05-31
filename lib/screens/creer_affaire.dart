import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'district_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:authentification_app/globals.dart' as globals;


class CreerAffaire extends StatefulWidget {
  const CreerAffaire({super.key});
  static const String pageRoute = 'creer_affaire';

  @override
  State<CreerAffaire> createState() => _CreerAffaireState();
}

class _CreerAffaireState extends State<CreerAffaire> {
  // Declare TextEditingControllers
  final TextEditingController typeController = TextEditingController();
  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchNextId(); // Fetch the next available ID when screen loads
  }

  /// Fetch the last stored ID and increment it
  
    Future<void> _fetchNextId() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('Affaire')
      .orderBy('id', descending: true)
      .limit(1)
      .get();

  int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['id'] + 1 : 1;

  setState(() {
    idController.text = nextId.toString();
  });
}

  /// Save new Affaire with auto-incremented ID
  Future<DocumentReference> _saveAffaire() async {
  FirebaseFirestore db = FirebaseFirestore.instance;
  int newId = int.parse(idController.text); // Get the new incremented ID

  // Get the current status value
  String status = statusController.text.trim();

  // Prepare timestamp fields
  Timestamp? createdAt;
  Timestamp? completedAt;

  if (status == 'En cours') {
    createdAt = Timestamp.now();
  } else if (status == 'Terminé') {
    completedAt = Timestamp.now();
  }

  // Build the data map
  Map<String, dynamic> affaireData = {
    'id': newId,
    'type': typeController.text,
    'titre': titreController.text,
    'description': descriptionController.text,
    'status': status,
    'validated': false,
    'date_deb_aff': createdAt,
    'date_fin_aff': completedAt,
  };

  // Save to Firestore and get reference
  DocumentReference newDoc = await db.collection('Affaire').add(affaireData);

  // Show success message
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Affaire ajoutée avec succès")),
  );

  // Clear fields
  typeController.clear();
  titreController.clear();
  descriptionController.clear();
  statusController.clear();

  _fetchNextId(); // Get the next available ID

  return newDoc; // ✅ return the created document reference
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
       appBar: AppBar(
        toolbarHeight: 60.0,

        leading: IconButton(onPressed: (){
          Navigator.pushNamed(context, DistrictPage.pageRoute);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 32.0,
        color: Colors.white,),
        title: Text(
          'DISTRICT',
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
                  height: 706.0,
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
                        child: Text('Nouvelle affaire',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30.0)),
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
                
                      /// Type Field
                       Padding(
  padding: const EdgeInsets.all(30.0),
  child: Center(
    child: SizedBox(
      width: 1100.0,
      child: DropdownButtonFormField<String>(
        value: typeController.text.isNotEmpty ? typeController.text : null,
        onChanged: (String? newValue) {
          if (newValue != null) {
            typeController.text = newValue;
          }
        },
        items: ['Réclamation', 'Remède à des chutes de tension', 'Amélioration du réseau']
            .map((status) => DropdownMenuItem(
                  value: status,
                  child: Text(status),
                ))
            .toList(),
        decoration: InputDecoration(
          labelText: 'Type',
          hintText: '(Réclamation, Remède à des chutes de tension, Amélioration du réseau)',
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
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
                
                      /// Titre Field
                      _buildTextField(titreController, 'Titre', 'Entrer le titre'),
                
                      /// Description Field
                      _buildTextField(descriptionController, 'Description', 'Entrer la description', minLines: 4),
                
                      /// Status Field
                    Padding(
  padding: const EdgeInsets.all(30.0),
  child: Center(
    child: SizedBox(
      width: 1100.0,
      child: DropdownButtonFormField<String>(
        value: statusController.text.isNotEmpty ? statusController.text : null,
        onChanged: (String? newValue) {
          if (newValue != null) {
            statusController.text = newValue;
          }
        },
        items: ['En attente', 'En cours', 'Terminé']
            .map((status) => DropdownMenuItem(
                  value: status,
                  child: Text(status),
                ))
            .toList(),
        decoration: InputDecoration(
          labelText: 'Status',
          hintText: '(En cours, En attente, Terminé)',
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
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
            ),

            /// Save Button
           Center(
  child: MyButton(
    color: const Color(0xFF060030),
    title: 'Sauvegarder',
    onPressed: () async {
      // 1. Sauvegarde + récupère le document
      DocumentReference docRef = await _saveAffaire();

      // 2. Lire les données sauvegardées
      DocumentSnapshot newDoc = await docRef.get();
      String status = newDoc['status'] ?? '';

      // 3. Mettre à jour les stats
      await FirebaseFirestore.instance.collection('Stats').doc('affaires').update({
        'total': FieldValue.increment(1),
      });

      // 4. Incrémenter coursattente si En cours ou En attente
      if (status == 'En cours' || status == 'En attente') {
        await FirebaseFirestore.instance.collection('Stats').doc('affaires').update({
          'coursattente': FieldValue.increment(1),
        });
      }

      // 5. Naviguer
      Navigator.pushNamed(context, DistrictPage.pageRoute);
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
