import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/creer_AAO.dart';
import 'package:authentification_app/screens/creer_contrat.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/historiquedam.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:authentification_app/screens/updatecontrat.dart';
import 'package:authentification_app/screens/updatecontratt.dart';
import 'package:authentification_app/screens/updatedam.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:html' as html;



class DamPage extends StatefulWidget {
  const DamPage({super.key});
static const pageRoute = 'dam_page';

  @override
  State<DamPage> createState() => _DamPageState();
}

class _DamPageState extends State<DamPage> {
  final TextEditingController entrepriseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  TextEditingController _searchController = TextEditingController();
  String _searchText = "";
  @override
  void initState() {
    super.initState();
    _fetchNextId(); // Fetch the next available ID when screen loads
     _searchController.addListener(() {
    setState(() {
      _searchText = _searchController.text.trim().toLowerCase();
    });
  });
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
              pw.Text('Contrat',
                  style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
             pw.Text('id: $id'),
             pw.SizedBox(height: 10), // 👈 spacing after ID
            pw.Text('Entreprise: $entreprise'),
            pw.SizedBox(height: 10), // 👈 spacing 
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

  /// Fetch the last stored ID and increment it
  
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
      'status': statusController.text,
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Contrat ajoutée avec succes")),
    );

    // Clear fields for the next entry
    entrepriseController.clear();
    descriptionController.clear();
    statusController.clear();

    _fetchNextId(); // Get the next available ID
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








 bool _menuOpen = false;
  String selectedStatus = '';
  final GlobalKey _bellKey = GlobalKey();
  Offset? _menuOffset;

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: const Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,

        leading: Icon(
          Icons.backpack_outlined,
          size: 30.0,
          color: Colors.white,
        ),
        title: Text(
          'DAM - Tableau De Bord',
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
        child: Row(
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
                     title: Text("Rôle: DAM"), // or any info you want
                   ),
                 ],
               ),
               
                           _menuItem(IconButton(onPressed: (){
                           
                           }, icon: Icon(Icons.campaign,
                           color: Color(0xFF060030),)), 'Avis Appel Offres'),
                           _menuItem(IconButton(onPressed: (){
                            
                           }, icon: Icon(Icons.article,
                           color: Color(0xFF060030),)), 'Contrats'),
                            _menuItem(IconButton(onPressed: (){
                             setState(() {
                      selectedStatus = 'termine';
                    });
                            }, icon: Icon(Icons.download,
                            color: Color(0xFF060030),)), 'Contrat telechargé'),
                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, HistoriquedamPage.pageRoute);}, icon: Icon(Icons.history,
                          color:  Color(0xFF060030),)), 'Historique des contrats'),
                          
                           // Night Mode Toggle
                           
                 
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
            
                         Padding(
                                      padding: const EdgeInsets.only(top: 10.0, right: 435.0, bottom: 10.0),
                                      child: SizedBox(
                                        width: 250,
                                        child: TextField(
                                          controller: _searchController,
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: Colors.white,
                                            hintText: 'Rechercher...',
                                            prefixIcon: Icon(Icons.search),
                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                          ),
                                        ),
                                      ),
                                    ),
                      
            
            
            
                      Padding(
                                  padding: const EdgeInsets.only(
                                    top: 20.0,
                                    right: 145.0,
                                    bottom: 20.0,
                                  ),
                                  
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      FloatingActionButton.extended(
                                        onPressed: (){
                                         setState(() {
                                         Navigator.pushNamed(context, CreerAao.pageRoute);
                                         });
                                        }, 
                                      icon: Icon(Icons.add,
                                      color: Colors.white,),
                                      label: Text('Créer appel offre',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20.0,
                                      ),
                                      ),
                                      backgroundColor: Color(0xFF060030),
                                      ),
                                    ],
                                  ),
                                ),
                                 ],
                  ),
            
            
                                 Padding(
                                   padding: const EdgeInsets.only(left: 00.0, right: 150.0),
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
                                                               padding: const EdgeInsets.only(left: 30.0, top: 20.0, bottom: 20.0),
                                                               child: Text(
                                                                 'Avis appels offres',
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
                                                                   .collection('AvisAppelOffre')
                                                                   .orderBy('id')
                                                                   .snapshots(),
                                                               builder: (context, snapshot) {
                                                                 if (!snapshot.hasData) return CircularProgressIndicator();
                                                              // Get full data
    final allAppels = snapshot.data!.docs.reversed.toList();

    // 🔍 Filter based on search text
    final filteredAppels = allAppels.where((doc) {
      final critere = doc['critere'].toString().toLowerCase();
      final description = doc['description'].toString().toLowerCase();
      return critere.contains(_searchText) || description.contains(_searchText);
    }).toList();
                                                       
                                                                 return Container(
                                                                   height: 300.0,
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
                                          'ID Aff',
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
                                          'Critéres de sélection',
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
                                      rows: filteredAppels.map((appel) {
                                        return DataRow(
                                          cells: [
                                            DataCell(
                                                Container(
                                                  width: 30.0,
                                                  child: Text(
                                                    '${appel['id']}',
                                                    style: TextStyle(
                                                      fontSize: 17.0,
                                                    ),
                                                  ),
                                                ),
                                                       
                                                       
                                              
                                            ),
                                            DataCell(Container(
                                              width: 322.0,
                                              child: Text(
                                                appel['description'],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            DataCell(Container(
                                              width: 325.0,
                                              child: Text(
                                                appel['critere'],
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
                                                            Updatedam(descriptionaff: appel.id),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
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
                                                    
                                                   await deleteDocumentAndReorder(
                                              collectionName: 'AvisAppelOffre',
                                              docIdToDelete: appel.id,
                                              deletedId: appel['id'],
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
                          height: 60.0,
                         ),
            
                     
                          Padding(
                            padding: const EdgeInsets.only(left: 580.0),
                            child: FloatingActionButton.extended(
                                    onPressed: () {
                                      setState(() {
                                        Navigator.pushNamed(
                                            context, CreerContrat.pageRoute);
                                      });
                                    },
                                    icon: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                    ),
                                    label: const Text(
                                      'Créer Contrat',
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
                        
                      
            
            
            
                     SizedBox(
                      height: 20.0,
                     ),
            
            
            
            
            
            
            
            
                              Padding(
                                padding: const EdgeInsets.only(right: 200.0, left: 50.0),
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
                                                            padding: const EdgeInsets.only(left: 30.0, top: 20.0, bottom: 20.0),
                                                            child: Text(
                                'Mes contrats',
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
                                  .collection('Contrat')
                                  .orderBy('id')
                                  .snapshots(),
                                                            builder: (context, snapshot) {
                                if (!snapshot.hasData) return CircularProgressIndicator();
                                final contrats = snapshot.data!.docs.reversed.toList();
                                                    
                                return Container(
                                  height: 300.0,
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
                                          'Entreprise',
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
                                      rows: contrats.map((contrat) {
                                        return DataRow(
                                          cells: [
                                            DataCell(
                                                Container(
                                                  width: 30.0,
                                                  child: Text(
                                                    '${contrat['id']}',
                                                    style: TextStyle(
                                                      fontSize: 17.0,
                                                    ),
                                                  ),
                                                ),
                                                    
                                                    
                                              
                                            ),
                                            DataCell(Container(
                                              width: 220.0,
                                              child: Text(
                                                contrat['entreprise'],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            DataCell(Container(
                                              width: 400.0,
                                              child: Text(
                                                contrat['description'],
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
                                                            Updatecontrat(Id: contrat.id),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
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
                                                   final data = contrat.data() as Map<String, dynamic>;
                         // Archive to 'affaire_history'
        await FirebaseFirestore.instance.collection('affairedam_history').add({
          ...data,
          'deletedAt': FieldValue.serverTimestamp(),
        });
                                                   await deleteDocumentAndReorder(
                                              collectionName: 'Contrat',
                                              docIdToDelete: contrat.id,
                                              deletedId: contrat['id'],
                                            );
                                            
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
              id: contrat['id'].toString(),
              entreprise: contrat['entreprise'],
              description: contrat['description'],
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
                        height: 80.0,
                      ),
                    
                  
                ],
              ),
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
   