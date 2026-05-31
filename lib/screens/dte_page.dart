import 'package:authentification_app/screens/UpdateDte.dart';
import 'package:authentification_app/screens/affairedte.dart';
import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/creer_aff_dte.dart';
import 'package:authentification_app/screens/creer_affaire.dart';
import 'package:authentification_app/screens/creer_fiche.dart';
import 'package:authentification_app/screens/historiquedte.dart';
import 'package:authentification_app/screens/telegram_side_panel.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:authentification_app/screens/updatedtee.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class DtePage extends StatefulWidget {
  const DtePage({super.key});

  static const String pageRoute = 'dte_page';
  @override
  State<DtePage> createState() => _DtePageState();
}

class _DtePageState extends State<DtePage> {

  @override
void initState() {
  super.initState();
  _searchController.addListener(() {
    setState(() {
      _searchText = _searchController.text.trim().toLowerCase();
    });
  });
}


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
                  .where('timestamp', isGreaterThan: Timestamp.fromMillisecondsSinceEpoch(0))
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

















  TextEditingController _searchController = TextEditingController();
  String _searchText = "";
  bool _menuOpen = false;
  String selectedStatus = '';
  final GlobalKey _bellKey = GlobalKey();
  Offset? _menuOffset;
  bool isValidated = false; // Declare this in your state class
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

final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> _toggleValidation(DocumentSnapshot doc) async {
  final currentState = doc['validated'] ?? false;

  // 1. Mettre à jour le champ 'validated' dans l'affaire
  await FirebaseFirestore.instance.collection('AffaireDTE').doc(doc.id).update({
    'validated': !currentState,
  });

  // 2. Référence au document de stats
  final statsRef = FirebaseFirestore.instance.collection('Stats').doc('affaires');

  // 3. Incrémenter ou décrémenter le compteur 'valide'
  await statsRef.update({
    'valide': FieldValue.increment(currentState ? -1 : 1),
  });
}



 Future<void> _toggleValidationDis(DocumentSnapshot doc) async {
  final currentState = doc['validated'] ?? false;

  // 1. Mettre à jour le champ 'validated' dans l'affaire
  await FirebaseFirestore.instance.collection('Affaire').doc(doc.id).update({
    'validated': !currentState,
  });

  // 2. Référence au document de stats
  final statsRef = FirebaseFirestore.instance.collection('Stats').doc('affaires');

  // 3. Incrémenter ou décrémenter le compteur 'valide'
  await statsRef.update({
    'valide': FieldValue.increment(currentState ? -1 : 1),
  });
}


  Future<void> sendNotification(String recipientId, String message) async {
  final currentUser = FirebaseAuth.instance.currentUser;

  await FirebaseFirestore.instance.collection('notifications').add({
    'recipientId': recipientId,
    'senderId': currentUser!.uid,
    'message': message,
    'timestamp': FieldValue.serverTimestamp(),
    'read': false,
  });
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
          'DTE - Tableau De Bord',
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
  ),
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
                image: DecorationImage(
                  image: AssetImage('images/sonelgaz.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      //hna yji side bar

           SingleChildScrollView(
              scrollDirection: Axis.vertical,
               child: Material(
                elevation: 25,
                 child: Container(
                  width: 280,
                  height: 1000, 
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
                             color: Color(0xFF060030),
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
                     title: Text("Rôle: DTE"), // or any info you want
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
                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, HistoriquedtePage.pageRoute);}, icon: Icon(Icons.history,
                          color:  Color(0xFF060030),)), 'Historique'),

                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, Affairedte.pageRoute);}, icon: Icon(Icons.history,
                          color:  Color(0xFF060030),)), 'Affaire'),
                          
                
                           
                 
                           _menuItem(IconButton(onPressed: (){Get.find<AuthController>().logout();}, icon: Icon(Icons.logout,
                           color: Color(0xFF060030),)), 'Deconnexion'),
                           
                 
                         
                 
                           // Footer
                           Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 90),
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                     
                            Padding(
                                padding: const EdgeInsets.only(top: 8.0, left: 50.0, bottom: 10.0),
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 15.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0, top: 10.0, left: 470.0,),
                              child: FloatingActionButton.extended(
                                onPressed: () {
                                  setState(() {
                                    Navigator.pushNamed(context, CreerAffDte.pageRoute);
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
                    ],
                  ),
              
              
              
              
                  Padding(
                    padding: const EdgeInsets.only(left: 40.0),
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
      .collection('AffaireDTE')
      .orderBy('id')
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
      height: 300.0,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: DataTable(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Color.fromARGB(255, 250, 130, 26)),
              top: BorderSide(color: Color.fromARGB(255, 250, 130, 26)),
            ),
          ),
          columnSpacing: 20,
          columns: const [
            DataColumn(label: Text('ID', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('Type', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('Titre', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('Description', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('Statut', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
            DataColumn(label: Text('', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
          ],
          rows: filteredAffaires.map((affaire) {
            final data = affaire.data() as Map<String, dynamic>;
            final isValidated = affaire['validated'] ?? false;
            final isPaye = data.containsKey('ispaye') ? data['ispaye'] : false;
            final isHighlighted = data['status'].toString().toLowerCase() == selectedStatus.toLowerCase();

            return DataRow(
              color: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> states) {
                  return isHighlighted ? Colors.red[100] : null;
                },
              ),
              cells: [
                DataCell(Container(width: 30.0, child: Text('${affaire['id']}', style: TextStyle(fontSize: 17.0)))),
                DataCell(Container(width: 100.0, child: Text(affaire['type'], overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)))),
                DataCell(Container(width: 100.0, child: Text(affaire['titre'], overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)))),
                DataCell(Container(width: 280.0, child: Text(affaire['description'], overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)))),
                DataCell(Container(width: 100, child: Text(affaire['status'], style: TextStyle(fontSize: 17.0)))),
                DataCell(
                  Tooltip(
                    message: 'modifier',
                    child: IconButton(
                      icon: Icon(Icons.edit, color: Color.fromARGB(255, 250, 130, 26)),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => Updatedte(Id: affaire.id)));
                      },
                    ),
                  ),
                ),
                DataCell(
                  Tooltip(
                    message: 'supprimer',
                    child: IconButton(
                      icon: Icon(Icons.delete, color: Color.fromARGB(255, 250, 130, 26)),
                      onPressed: () async {
                         final data = affaire.data() as Map<String, dynamic>;
                         // Archive to 'affaire_history'
        await FirebaseFirestore.instance.collection('affairedte_history').add({
          ...data,
          'deletedAt': FieldValue.serverTimestamp(),
        });
                        await deleteDocumentAndReorder(
                          collectionName: 'AffaireDTE',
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
                DataCell(
                  Tooltip(
                    message: 'valider',
                    child: IconButton(
                      icon: Icon(
                        Icons.check,
                        color: isValidated
                            ? Color.fromARGB(255, 0, 182, 6)
                            : Color.fromARGB(255, 250, 130, 26),
                      ),
                      onPressed: () async {
                        await _toggleValidation(affaire);
                        await sendNotification('RECEIVER_UID_HERE', '✅ You have a new validated task!');
                        setState(() {});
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
)

                          ],
                        ),
                      ),
                    ),
                  ),
              
              
              
                  SizedBox(
                    height: 80.0,
                  ),
              
              
              
              
              
                  Padding(
                    padding: const EdgeInsets.only(left: 40.0),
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
                                'Mes affaires recu',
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
                      .where('status', isEqualTo: 'Terminé') // Afficher uniquement les affaires envoyées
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
                      height: 300.0,
                      child: SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: DataTable(
                                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: const Color.fromARGB(255, 250, 130, 26)),
                      top: BorderSide(color: const Color.fromARGB(255, 250, 130, 26)),
                    ),
                                  ),
                                  columnSpacing: 20,
                                  columns: const [
                    DataColumn(label: Text('ID', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Type', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Titre', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Description', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Statut', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
                                  ],
                                  rows: filteredAffaires.map((affaire) {
                    final data = affaire.data() as Map<String, dynamic>;
                              final isValidated = affaire['validated'] ?? false;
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
                          child: Text('${data['id']}', style: TextStyle(fontSize: 17.0)),)),
                        DataCell(Container(
                          width: 100.0,
                          child: Text('${data['type']}', overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)),)),
                        DataCell(Container(
                          width: 100.0,
                          child: Text('${data['titre']}', overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)),)),
                        DataCell(Container(
                          width: 400.0,
                          child: Text('${data['description']}', overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17.0)),)),
                        DataCell(Container(
                          width: 100.0,
                          child: Text('${data['status']}', style: TextStyle(fontSize: 17.0)),)),
                          DataCell(
                                              Tooltip(
                                                message: 'valider',
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.check,
                                                    color: isValidated ? const Color.fromARGB(255, 0, 182, 6) : const Color.fromARGB(
                                                            255, 250, 130, 26),
                                                  ),
                                                onPressed: () async {
                                  _toggleValidationDis(affaire); // your existing logic
                                  await sendNotification('RECEIVER_UID_HERE', '✅ You have a new validated task!');
                                },
                                                    //ScaffoldMessenger.of(context)
                                                     //   .showSnackBar(
                                                     //// SnackBar(
                                                      //    content: Text(
                                                       //       "Affaire validée avec succès")),
                                                  //  );
                                                  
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
                                )
                                
                          ],
                        ),
                      ),
                    ),
                  ),
                  
              SizedBox(
                height: 80.0,
              ),
                ],
              ),
            ),

            SizedBox(
              height: 80.0,
            ),
          ],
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
