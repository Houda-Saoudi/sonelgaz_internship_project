import 'package:authentification_app/screens/affaire.dart';
import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/creer_affaire.dart';
import 'package:authentification_app/screens/creer_fiche.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/historiquedis.dart';
import 'package:authentification_app/screens/telegram_side_panel.dart';
import 'package:authentification_app/screens/theme_provider.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:authentification_app/screens/updateT.dart';
import 'package:authentification_app/screens/updatechiffre.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:authentification_app/firebase_options.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';


import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:html' as html;

class DistrictPage extends StatefulWidget {
  const DistrictPage({super.key});
  

  static const pageRoute = 'district_page';

  @override
  State<DistrictPage> createState() => _DistrictPageState();
}

class _DistrictPageState extends State<DistrictPage> {

  OverlayEntry? _overlayEntry;

void _showNotificationOverlay(BuildContext context) {
  if (_overlayEntry != null) return; // Prevent multiple

  final overlay = Overlay.of(context);
  final renderBox = context.findRenderObject() as RenderBox;
  final size = renderBox.size;
  final offset = renderBox.localToGlobal(Offset.zero);

  _overlayEntry = OverlayEntry(
  builder: (_) => Positioned(
    top: kToolbarHeight + 80,
    left: 90,
    width: 300,
    child: Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(8),
        color: Colors.white,
        height: 400,
        child: FutureBuilder<User?>(
          future: Future.value(FirebaseAuth.instance.currentUser),
          builder: (context, userSnapshot) {
            if (!userSnapshot.hasData) {
              return Center(child: CircularProgressIndicator());
            }

            final currentUser = userSnapshot.data!;

            return StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('notifications')
                  .where('recipientId', isEqualTo: currentUser.uid)
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

                final notifications = snapshot.data!.docs;
                if (notifications.isEmpty) return Text('No notifications');

                return ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final data = notifications[index].data() as Map<String, dynamic>;
                    return ListTile(
                      leading: Icon(Icons.check_circle_outline),
                      title: Text(data['message']),
                      subtitle: Text(data['timestamp']?.toDate().toString() ?? ''),
                      trailing: data['read'] ? null : Icon(Icons.fiber_new, color: Colors.red),
                      onTap: () {
                        notifications[index].reference.update({'read': true});
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    ),
  ),
);


  overlay.insert(_overlayEntry!);
}

 void _hideNotificationOverlay() {
  _overlayEntry?.remove();
  _overlayEntry = null;
}


 String selectedStatus = ''; // example: 'en cours', 'en attente', 'terminé'
 Offset? _menuOffset;
  final GlobalKey _bellKey = GlobalKey();
  bool _menuOpen = false;
  final _formKey = GlobalKey<FormState>();
  final _formKey1 = GlobalKey<FormState>();
  final TextEditingController _coutController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  TextEditingController _searchController = TextEditingController();
  String _searchText = "";


  void _showEstimationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) => SizedBox(
        height: 100.0,
        child: AlertDialog(
          title: Text('Estimation de l\'affaire'),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: _idController,
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'ID',
                    hintText: '',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Veuillez entrer un montant';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Veuillez entrer un nombre valide';
                    }
                    return null;
                  },
                ),
              ),
           
        
          Form(
            key: _formKey1,
            child: TextFormField(
              controller: _coutController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Coût',
                hintText: 'DA',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Veuillez entrer un montant';
                }
                if (double.tryParse(value) == null) {
                  return 'Veuillez entrer un nombre valide';
                }
                return null;
              },
            ),
          ),
          ],
        ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // ferme le dialog
              },
              child: Text('Annuler',
              style: TextStyle(
                color: Color(0xFF060030),
              ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final estimation = _coutController.text.trim();
                  Navigator.of(context).pop(); }
                  setState((){
                  Navigator.pushNamed(context, DistrictPage.pageRoute);
                CollectionReference collRef = FirebaseFirestore.instance.collection('Chiffrage');
                collRef.add({
                   'Id': int.parse(_idController.text), 
                    'cout': int.parse(_coutController.text), 
                });
                 });
              },
              child: Text('Valider',
              style: TextStyle(
                color: Color(0xFF060030),
              ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
   void initState() {
    super.initState();
    _fetchNextId();
    _fetchNextIdFiche();
    _fetchNextIdChiffre(); 
     // Fetch the next available ID when screen loads
      _searchController.addListener(() {
    setState(() {
      _searchText = _searchController.text.trim().toLowerCase();
    });
  });
  }



Future<void> generateAndSavePdf({
    required String id,
    required String description,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Fiche technique',
                  style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
             pw.Text('id: $id'),
             pw.SizedBox(height: 10), // 👈 spacing after ID
    
    // 👈 spacing 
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
    ..setAttribute('download', 'fiche_$id.pdf')
    ..click();
  html.Url.revokeObjectUrl(url);
   
  }

  Future<void> _fetchNextId() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('Affaire')
      .orderBy('id')
      .limit(1)
      .get();

  int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['id'] + 1 : 1;

  setState(() {
    _idController.text = nextId.toString();
  });
  }
  Future<void> _fetchNextIdFiche() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('FicheTechnique')
      .orderBy('id')
      .limit(1)
      .get();

  int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['id'] + 1 : 1;

  setState(() {
    _idController.text = nextId.toString();
  });
  }
  Future<void> _fetchNextIdChiffre() async {
  FirebaseFirestore db = FirebaseFirestore.instance;

  QuerySnapshot snapshot = await db
      .collection('Chiffrage')
      .orderBy('Id', descending: true)
      .limit(1)
      .get();

  int nextId = snapshot.docs.isNotEmpty ? snapshot.docs.first['Id'] + 1 : 1;

  setState(() {
    _idController.text = nextId.toString();
  });
  }


  Future<void> deleteDocumentAndReorder({
  required String collectionName,
  required String docIdToDelete,
  required int deletedId,
}) async {
  final collection = FirebaseFirestore.instance.collection(collectionName);

  // 1. Delete the target document
  await collection.doc(docIdToDelete).delete();

  // 2. Get all docs with id > deletedId
  final snapshot = await collection
      .where('id', isGreaterThan: deletedId)
      .orderBy('id')
      .get();

  // 3. Decrement each id by 1
  for (final doc in snapshot.docs) {
    final currentId = doc['id'] as int;
    await collection.doc(doc.id).update({'id': currentId - 1});
  }
}
 @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
         
        leading: Icon(
          Icons.backpack_outlined,
          size: 30.0,
          color: Colors.white,
        ),
        title: Text(
          'DISTRICT - Tableau De Bord',
          style: TextStyle(
            fontSize: 27.0,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF060030),
        bottom: PreferredSize(
    preferredSize: Size.fromHeight(1.0),
    child: Container(
      color: Color(0xFF060030), // Border color
      height: 1.0, // Border thickness
    ),
  ), //Color(0xFF060030),
        // Color.fromARGB(231, 197, 197, 197),
        // const Color.fromARGB(255, 250, 130, 26),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Container(
                        width: 50.0,
                        height: 50.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle, // Make it circular
                          image: DecorationImage(image: AssetImage('images/sonelgaz.jpg'),
                          fit: BoxFit.cover,
                          ),
                        ),
                        
                      ),
          ),

          

          
      ],
    ),
        
      
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Stack(
          children:[
            Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              
                //hna yji side bar
             SingleChildScrollView(
              scrollDirection: Axis.vertical,
               child: Material(
                elevation: 25,
                 child: Container(
                  width: 280,
                  height: 1550, 
                  decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          right: BorderSide(color: //Color.fromARGB(231, 197, 197, 197),
                              Color(0xFF060030),
                          width: 1.5,),
                        ),
                        borderRadius: BorderRadius.circular(0),
                      ),
                  // Adjust as needed
                     //  color: const Color.fromARGB(255, 255, 255, 255),
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           // Profile Section
                           Container(
                             padding: EdgeInsets.all(16),
                             child: Row(
                  children: [
                   
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saoudi Houda',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'saoudihouda524@gmail.com',
                            style: TextStyle(
                              fontSize: 11.0,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      key: _bellKey,
                   onTap: () {
                     final RenderBox renderBox = _bellKey.currentContext!.findRenderObject() as RenderBox;
                     final offset = renderBox.localToGlobal(Offset.zero);
                     setState(() {
                       _menuOffset = offset;
                       _menuOpen = !_menuOpen;
                     });
                   },
                      child: IconButton(
                                  onPressed: () {
                          if (_overlayEntry == null) {
                            _showNotificationOverlay(context);
                          } else {
                            _hideNotificationOverlay();
                          }
                        },
                                  
                                  
                                   icon: Icon(Icons.notifications,
                                   color: Color(0xFF060030),),),
                    ),
                  ],
                             ),
                           ),
                 
                           Divider(
                            color:  Color(0xFF060030),
                           ),
                 
                           // Menu Items
                          ExpansionTile(
                 leading: Icon(Icons.person,
                 color: Color(0xFF060030),),
                 title: Text("Mon Profil"),
                 trailing: Icon(Icons.arrow_drop_down,
                 color: Color(0xFF060030),),
                 children: [
                   ListTile(
                     leading: Icon(Icons.badge,
                     color: Color(0xFF060030),),
                     title: Text("ID: 123"),
                   ),
                   ListTile(
                     leading: Icon(Icons.phone,
                     color: Color(0xFF060030),),
                     title: Text("Mobile: 0782247118"),
                   ),
                   ListTile(
                     leading: Icon(Icons.admin_panel_settings,
                    color:  Color(0xFF060030),),
                     title: Text("Rôle: DISTRICT"), // or any info you want
                   ),
                 ],
               ),
               
                           _menuItem(IconButton(onPressed: (){
                            setState(() {
                     selectedStatus = 'En cours';
                      print("Selected status: $selectedStatus");
                   });
                           }, icon: Icon(Icons.timelapse,
                           color: Color(0xFF060030),)), 'Affaire en cours'),
                           _menuItem(IconButton(onPressed: (){
                            setState(() {
                     selectedStatus = 'En attente';
                   });
                           }, icon: Icon(Icons.hourglass_top,
                           color: Color(0xFF060030),)), 'Affaire en attente'),
                           _menuItem(IconButton(onPressed: (){
                            setState(() {
                     selectedStatus = 'Terminé';
                   });
                           }, icon: Icon(Icons.check_box,
                           color: Color(0xFF060030),)), 'Affaire Terminé'),
                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, HistoriquePage.pageRoute);}, icon: Icon(Icons.history,
                          color:  Color(0xFF060030),)), 'Historique'),

                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, AffairePage.pageRoute);}, icon: Icon(Icons.work,
                          color:  Color(0xFF060030),)), 'Affaire'),
                          
                           
                           _menuItem(IconButton(onPressed: (){Get.find<AuthController>().logout();}, icon: Icon(Icons.logout,
                           color: Color(0xFF060030),)), 'Deconnexion'),
                           
                 
                         
                 
                           // Footer
                           Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 90.0),
                             child: Text(
                  'Programme Propre - Sonelgaz',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                             ),
                           ),
                         ],
                       ),














                       
                 ),
               ),
             ),
            
























            


             SingleChildScrollView(
              scrollDirection: Axis.vertical,
               child: Column(
                         //  mainAxisAlignment: MainAxisAlignment.start,
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                            

//                 Chip(
//   label: Text("Utilisateur actif"),
//   avatar: Icon(Icons.verified, color: Colors.green),
// ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 0.0, top: 0.0),
                      child: Row(
                   //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                  Padding(
                              padding: const EdgeInsets.only(top: 20.0, left: 50.0, bottom: 20.0),
                              child: SizedBox(
                                width: 250,
                                child: TextField(
                                  controller: _searchController,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    hintText: 'Rechercher une affaire...',
                                    prefixIcon: Icon(Icons.search),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                    contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                  ),
                                ),
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20.0, top: 20.0, left: 480.0),
                            child: FloatingActionButton.extended(
                              onPressed: () {
                                setState(() {
                                  Navigator.pushNamed(
                                      context, CreerAffaire.pageRoute);
                                });
                              },
                              icon: const Icon(
                                Icons.add,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'Créer affaire',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                ),
                              ),
                              //  backgroundColor: const Color.fromARGB(255, 224, 59, 9),
                              backgroundColor:
                                  //const Color.fromARGB(255, 35, 86, 255),
                                  Color(0xFF060030),
                            ),
                          ),
                        ],
                      ),
                    ),
                 
               
               
               
                Padding(
                  padding: const EdgeInsets.only(left: 50.0),
                  child: Material(
                    elevation: 10.0,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 910.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: //Color.fromARGB(231, 197, 197, 197),
                              const Color.fromARGB(255, 250, 130, 26),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 30.0, top: 20.0, bottom: 20.0),
                            child: Text(
                              'Mes affaires',
                              style: TextStyle(
                                //    color: const Color.fromARGB(255, 238, 63, 10),
                    
                                color: Colors.black,
                                fontFamily:
                                    'fonts/Roboto-Italic-VariableFont_wdth,wght.ttf',
                                fontWeight: FontWeight.bold,
                                fontSize: 30.0,
                              ),
                            ),
                          ),
                          StreamBuilder<QuerySnapshot>(
                            stream: FirebaseFirestore.instance
                                .collection('Affaire')
                                .orderBy('id') // ✅ ensures correct ordering
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) return CircularProgressIndicator();
                              // Get full data
    final allAffaires = snapshot.data!.docs.reversed.toList();

    // 🔍 Filter based on search text
    final filteredAffaires = allAffaires.where((doc) {
      final type = doc['type'].toString().toLowerCase();
      final titre = doc['titre'].toString().toLowerCase();
      final description = doc['description'].toString().toLowerCase();
      return titre.contains(_searchText) || description.contains(_searchText) || type.contains(_searchText);
    }).toList();
                    
                              return Container(
                                height: 301.0,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: DataTable(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                            color: const Color.fromARGB(
                                                255, 250, 130, 26)),
                                        top: BorderSide(
                                            color: const Color.fromARGB(
                                                255, 250, 130, 26)),
                                      ),
                                    ),
                                    columnSpacing: 20,
                                    columns: const [
                                      DataColumn(
                                          label: Text(
                                        'ID',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Type',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Titre',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Description',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Statut',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        '',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        '',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                     
                                    ],
                                    rows: filteredAffaires.map((affaire) {
                                      final data = affaire.data() as Map<String, dynamic>;
final isHighlighted = data['status'].toString().toLowerCase() == selectedStatus.toLowerCase();                                     
                                      return DataRow(
                                         color: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) {
          return isHighlighted ? Colors.red[100] : null; // Highlighted row
        },
      ),
                                        cells: [
                                          DataCell(Container(
                                            width: 30,
                                            child: Text(
                                              '${affaire['id']}',
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(
                                            Container(
                                              width: 100.0,
                                              child: Text(
                                                affaire['type'],
                                              overflow: TextOverflow.ellipsis,

                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                  color: isHighlighted ? Colors.red : Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataCell(Container(
                                            width: 100.0,
                                            child: Text(
                                              affaire['titre'],
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(Container(
                                            width: 330.0,
                                            child: Text(
                                              affaire['description'],
                                              overflow: TextOverflow.ellipsis,
                                              // trimMode: TrimMode.Line,
                                              // trimLines: 1,
                                              // colorClickableText: Colors.pink,
                                              // trimCollapsedText: 'voir plus',
                                              // trimExpandedText: 'voir moins',
                    
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(Container(
                                            width: 100.0,
                                            child: Text(
                                              affaire['status'],
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(
                                            Tooltip(
                                              message: 'Modifier',
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.edit,
                                                  color: const Color.fromARGB(255, 250, 130, 26),
                                                ),
                                                onPressed: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          Update(Id: affaire.id),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                         DataCell(
  Tooltip(
    message: 'Supprimer',
    child: IconButton(
      icon: Icon(
        Icons.delete,
        color: Color.fromARGB(255, 250, 130, 26),
      ),
      onPressed: () async {
        final data = affaire.data() as Map<String, dynamic>;

        // Archive to 'affaire_history'
        await FirebaseFirestore.instance.collection('affaire_history').add({
          ...data,
          'deletedAt': FieldValue.serverTimestamp(),
        });

        // Delete the document and reorder
        await deleteDocumentAndReorder(
          collectionName: 'Affaire',
          docIdToDelete: affaire.id,
          deletedId: affaire['id'],
        );
        FirebaseFirestore.instance
  .collection('Stats')
  .doc('affaires')
  .update({'refusees': FieldValue.increment(1)});
  FirebaseFirestore.instance
  .collection('Stats')
  .doc('affaires')
  .update({'total': FieldValue.increment(-1)});

      },
    ),
  ),
),

                                          
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),


                SizedBox(
                  height: 80.0,
                ),
                         
                         
                         
                         
                         
                         
                 
                         
                         
                         
                         
                         
                         
                         
                Padding(
                  padding: const EdgeInsets.only(left: 50.0),
                  child: Material(
                    elevation: 10.0,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 910.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: //Color.fromARGB(231, 197, 197, 197),
                              const Color.fromARGB(255, 250, 130, 26),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 30.0, top: 20.0, bottom: 20.0),
                            child: Text(
                              ' Mes affaires reçues',
                              style: TextStyle(
                                //    color: const Color.fromARGB(255, 238, 63, 10),
                    
                                color: Colors.black,
                                fontFamily:
                                   'fonts/Roboto-Italic-VariableFont_wdth,wght.ttf',
                                fontWeight: FontWeight.bold,
                                fontSize: 30.0,
                              ),
                            ),
                          ),
                          StreamBuilder<QuerySnapshot>(
                            stream: FirebaseFirestore.instance
                                .collection('Affaire')
                               .where('validated', isEqualTo: true)
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) return CircularProgressIndicator();
                              // Get full data
    final allAffaires = snapshot.data!.docs.reversed.toList();

    // 🔍 Filter based on search text
    final filteredAffaires = allAffaires.where((doc) {
      final type = doc['type'].toString().toLowerCase();
      final titre = doc['titre'].toString().toLowerCase();
      final description = doc['description'].toString().toLowerCase();
      return titre.contains(_searchText) || description.contains(_searchText) || type.contains(_searchText);
    }).toList();
                    
                              return Container(
                                height: 301.0,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: DataTable(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                            color: const Color.fromARGB(
                                                255, 250, 130, 26)),
                                        top: BorderSide(
                                            color: const Color.fromARGB(
                                                255, 250, 130, 26)),
                                      ),
                                    ),
                                    columnSpacing: 20,
                                    columns: const [
                                      DataColumn(
                                          label: Text(
                                        'ID',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Type',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Titre',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Description',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        'Statut',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        '',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                      DataColumn(
                                          label: Text(
                                        '',
                                        style: TextStyle(
                                          fontSize: 20.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )),
                                    ],
                                    rows: filteredAffaires.map((affaire) {
                                      final data = affaire.data() as Map<String, dynamic>;
final isHighlighted = data['status'].toString().toLowerCase() == selectedStatus.toLowerCase();

                                      return DataRow(
                                        color: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) {
          return isHighlighted ? Colors.red[100] : null; // Highlighted row
        },
      ),
                                        cells: [
                                          DataCell(Container(
                                            width: 30.0,
                                            child: Text(
                                              '${affaire['id']}',
                                              style: TextStyle(
                                                fontSize: 17.0,
                                               color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(
                                            Container(
                                              width: 100.0,
                                              child: Text(
                                                affaire['type'],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                  color: isHighlighted ? Colors.red : Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataCell(Container(
                                            width: 100.0,
                                            child: Text(
                                              affaire['titre'],
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(Container(
                                            width: 330.0,
                                            child: Text(
                                              affaire['description'],
                                              overflow: TextOverflow.ellipsis,
                                              // trimMode: TrimMode.Line,
                                              // trimLines: 1,
                                              // colorClickableText: Colors.pink,
                                              // trimCollapsedText: 'voir plus',
                                              // trimExpandedText: 'voir moins',
                    
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(Container(
                                            width: 100.0,
                                            child: Text(
                                              affaire['status'],
                                              style: TextStyle(
                                                fontSize: 17.0,
                                                color: isHighlighted ? Colors.red : Colors.black,
                                              ),
                                            ),
                                          )),
                                          DataCell(
                                            Tooltip(
                                              message: 'Créer fiche technique',
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.description,
                                                  color: const Color.fromARGB( 255, 250, 130, 26),
                                                ),
                                                onPressed: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (_) => CreerFiche()),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Tooltip(
                                              message: 'Chiffrer',
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.format_list_numbered,
                                                  color: const Color.fromARGB(
                                                      255, 250, 130, 26),
                                                ),
                                                onPressed: _showEstimationDialog,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),


                SizedBox(
                  height: 80.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 50.0),
                      child: Material(
                        elevation: 10.0,
                                      borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 440.0,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: //Color.fromARGB(231, 197, 197, 197),
                                  const Color.fromARGB(255, 250, 130, 26),
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 30.0, top: 20.0, bottom: 20.0),
                                child: Text(
                                  'Mes fiches',
                                  style: TextStyle(
                                    //    color: const Color.fromARGB(255, 238, 63, 10),
                        
                                    color: Colors.black,
                                    fontFamily:
                                        'fonts/Roboto-Italic-VariableFont_wdth,wght.ttf',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30.0,
                                  ),
                                ),
                              ),
                              StreamBuilder<QuerySnapshot>(
                                stream: FirebaseFirestore.instance
                                    .collection('FicheTechnique')
                                    .orderBy('id') // ✅ ensures correct ordering
                                    .snapshots(),
                                builder: (context, snapshot) {
                                  if (!snapshot.hasData)
                                    return CircularProgressIndicator();
                                  final fiches = snapshot.data!.docs.reversed.toList();
                        
                                  return Container(
                                    height: 301.0,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: DataTable(
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                                color: const Color.fromARGB(
                                                    255, 250, 130, 26)),
                                            top: BorderSide(
                                                color: const Color.fromARGB(
                                                    255, 250, 130, 26)),
                                          ),
                                        ),
                                        columnSpacing: 20,
                                        columns: const [
                                          DataColumn(
                                              label: Text(
                                            'ID aff',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )),
                                          DataColumn(
                                              label: Text(
                                            'Description',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )),
                                          // DataColumn(
                                          //     label: Text(
                                          //   'Statut',
                                          //   style: TextStyle(
                                          //     fontSize: 20.0,
                                          //     fontWeight: FontWeight.bold,
                                          //   ),
                                          // )),
                                          DataColumn(
                                              label: Text(
                                            '',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )),
                                          DataColumn(
                                              label: Text(
                                            '',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )),
                                          DataColumn(
                                              label: Text(
                                            '',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )),
                                        ],
                                        rows: fiches.map((fiche) {
                                          return DataRow(
                                            cells: [
                                              DataCell(Container(
                                                width: 25.0,
                                                child: Text(
                                                  '${fiche['id']}',
                                                  style: TextStyle(
                                                    fontSize: 20.0,
                                                  ),
                                                ),
                                              )),
                                              DataCell(Container(
                                                width: 140.0,
                                                child: Text(
                                                  fiche['description'],
                                                  overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: 17.0,
                                                  ),
                                                ),
                                              )),
                                              // DataCell(Container(
                                              //   width: 100.0,
                                              //   child: Text(
                                              //     fiche['status'],
                                              //     overflow: TextOverflow.ellipsis,
                                              //     // trimMode: TrimMode.Line,
                                              //     // trimLines: 1,
                                              //     // colorClickableText: Colors.pink,
                                              //     // trimCollapsedText: 'voir plus',
                                              //     // trimExpandedText: 'voir moins',
                        
                                              //     style: TextStyle(
                                              //       fontSize: 17.0,
                                              //     ),
                                              //   ),
                                              // )),
                                              DataCell(
                                                Tooltip(
                                                  message: 'modifier',
                                                  child: IconButton(
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: const Color.fromARGB(
                                                          255, 250, 130, 26),
                                                    ),
                                                    onPressed: () {
                                                      Navigator.of(context).push(
                                                        MaterialPageRoute(
                                                          builder: (_) =>
                                                              UpdateT(Id: fiche.id),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                 //DataCell(
                                     //       Tooltip(
                                      //        message: 'Supprimer',
                                    //          child: IconButton(
                                    //            icon: Icon(
                                    //              Icons.delete,
                                   //               color: const Color.fromARGB(
                                    //                  255, 250, 130, 26),
                                    //            ),
                                    //            onPressed: () async {
                                    //             await deleteDocumentAndReorder(
                                 // collectionName: 'Affaire',
                                //  docIdToDelete: affaire.id,
                                //  deletedId: affaire['id'],
                                //);
                                              
                                              DataCell(
                                                Tooltip(
                                                  message: 'supprimer',
                                                  child: IconButton(
                                                    icon: Icon(
                                                      Icons.delete,
                                                      color: const Color.fromARGB(
                                                          255, 250, 130, 26),
                                                    ),
                                                    onPressed: () async {
                                                      print('Deleting docId: ${fiche.id}, deletedId: ${fiche['id']}');
                                                      final deletedId = int.tryParse(fiche['id'].toString()) ?? 0;
                                                 await deleteDocumentAndReorder(
                                  collectionName: 'FicheTechnique',
                                  docIdToDelete: fiche.id,
                                  deletedId: fiche['id'],
                                );
                                 print('Delete function called');
                                
                                                },
                                                  ),
                                                ),
                                              ),
                                               DataCell(
      Tooltip(
        message: 'Télécharger PDF',
        child: IconButton(
          icon: Icon(
            Icons.download,
            color: Color.fromARGB(255, 250, 130, 26),
          ),
          onPressed: () async {
            await generateAndSavePdf(
              id: fiche['id'].toString(),
              description: fiche['description'],
            );
          },
        ),
      ),
    ),
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
               
               
                    SizedBox(
                      width: 30.0,
                    ),
                    Material(
                      elevation: 10.0,
                  borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 440.0,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: // Color.fromARGB(231, 197, 197, 197),
                                const Color.fromARGB(255, 250, 130, 26),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 30.0, top: 20.0, bottom: 20.0),
                              child: Text(
                                'Affaire chiffrée',
                                style: TextStyle(
                                  //    color: const Color.fromARGB(255, 238, 63, 10),
                      
                                  color: Colors.black,
                                  fontFamily:
                                      'fonts/Roboto-Italic-VariableFont_wdth,wght.ttf',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30.0,
                                ),
                              ),
                            ),
                            StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('Chiffrage')
                                  .orderBy('Id') // ✅ ensures correct ordering
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData)
                                  return CircularProgressIndicator();
                                final chiffres = snapshot.data!.docs.reversed.toList();
                      
                                return Container(
                                  height: 301.0,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: DataTable(
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                              color: const Color.fromARGB(
                                                  255, 250, 130, 26)),
                                          top: BorderSide(
                                              color: const Color.fromARGB(
                                                  255, 250, 130, 26)),
                                        ),
                                      ),
                                      columnSpacing: 20,
                                      columns: const [
                                        DataColumn(
                                            label: Text(
                                          'ID aff',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                        
                                        DataColumn(
                                            label: Text(
                                          'Coût',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                       
                                        DataColumn(
                                            label: Text(
                                          '',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                        DataColumn(
                                            label: Text(
                                          '',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                      ],
                                      rows: chiffres.map((chiffre) {
                                        return DataRow(
                                          cells: [
                                            DataCell(Container(
                                            width: 20.0,
                                              child: Text(
                                                '${chiffre['Id']}',
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            
                                            DataCell(Container(
                                              width: 200.0,
                                              child: Text(
                                                '${chiffre['cout']}',
                                                overflow: TextOverflow.ellipsis,
                                                // trimMode: TrimMode.Line,
                                                // trimLines: 1,
                                                // colorClickableText: Colors.pink,
                                                // trimCollapsedText: 'voir plus',
                                                // trimExpandedText: 'voir moins',
                      
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            DataCell(
                                              Tooltip(
                                                message: 'Modifier',
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.edit,
                                                    color: const Color.fromARGB(
                                                        255, 250, 130, 26),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                        builder: (_) =>
                                                            Updatechiffre(Id: chiffre.id),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Tooltip(
                                                message: 'Supprimer',
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.delete,
                                                    color: const Color.fromARGB(
                                                        255, 250, 130, 26),
                                                  ),
                                                  onPressed: () async {
                                                 //    final deletedId = int.tryParse(chiffre['id'].toString()) ?? 0;
                                               await deleteDocumentAndReorder(
                           collectionName: 'Chiffrage',
                           docIdToDelete: chiffre.id,
                           deletedId: chiffre['Id'],
                         );
                         
                                              },
                                                ),
                                              ),
                                            ),
                                            
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 80.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [],
                  ),
                ),
                         
                         
                         

                         
                         
                           ],
                         ),
             ),




















































          if (_menuOpen)
          Positioned(
            left:  _menuOffset!.dx,
            top: _menuOffset!.dy + 40, // 40 to drop it below the bell icon,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 250,
                constraints: BoxConstraints(maxHeight: 400),
                padding: EdgeInsets.all(8),
                color: Colors.white,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('notifications')
                      .where('recipientId', isEqualTo: currentUser!.uid)
                      .orderBy('timestamp', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return CircularProgressIndicator();
                    final notifications = snapshot.data!.docs;

                    if (notifications.isEmpty) {
                      return Text('No notifications');
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        final data = notifications[index].data() as Map<String, dynamic>;

                        return ListTile(
                          leading: Icon(Icons.check_circle_outline),
                          title: Text(data['message']),
                          subtitle: Text(data['timestamp']?.toDate().toString() ?? ''),
                          trailing: data['read'] ? null : Icon(Icons.fiber_new, color: Colors.red),
                          onTap: () async {
                            // Optional: mark as read on tap
                            await notifications[index].reference.update({'read': true});
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          ],
        ),
          ]
      ),
      ),
    );
  }
  Widget _menuItem(Widget leadingIcon, String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Row(
      children: [
        leadingIcon,
        SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(fontSize: 16),
        ),
      ],
    ),
  );
}

}
