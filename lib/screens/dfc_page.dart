import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/historiquedfc.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:authentification_app/screens/updatecontrat.dart';
import 'package:authentification_app/screens/updatedfc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'creer_dossier.dart';
class DfcPage extends StatefulWidget {
  const DfcPage({super.key});
static const String pageRoute = 'dfc_page';
  @override
  State<DfcPage> createState() => _DfcPageState();
}

class _DfcPageState extends State<DfcPage> {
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


TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  @override
   void initState() {
    super.initState();
    _searchController.addListener(() {
    setState(() {
      _searchText = _searchController.text.trim().toLowerCase();
    });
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




 bool _menuOpen = false;
  bool? selectedStatus;
  final GlobalKey _bellKey = GlobalKey();
  Offset? _menuOffset;
   bool isPaye = false;

   final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> _toggleValidation(DocumentSnapshot doc) async {
    final currentState = doc['ispaye'] ?? false;
    await db.collection('Entreprise').doc(doc.id).update({
      'ispaye': !currentState,
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
        leading: Icon(Icons.backpack_outlined,
        size: 30.0,
        color: Colors.white,
        ),
        title: Text('DFC - Tableau De Bord',
        style: TextStyle(
          fontSize: 27.0,
          color: Colors.white,
        ),
        ),
        backgroundColor:Color(0xFF060030),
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
                     title: Text("Rôle: DFC"), // or any info you want
                   ),
                 ],
               ),
               
                           _menuItem(IconButton(onPressed: (){
                            setState(() {
                     selectedStatus = true;
                      print("Selected status: $selectedStatus");
                   });
                           }, icon: Icon(Icons.check_circle,
                           color: Color(0xFF060030),)), 'Entreprises payées'),
                           _menuItem(IconButton(onPressed: (){
                            setState(() {
                     selectedStatus = false;
                   });
                           }, icon: Icon(Icons.cancel,
                           color: Color(0xFF060030),)), 'Entreprise non payées'),
                  //          _menuItem(IconButton(onPressed: (){
                  //           setState(() {
                  //    selectedStatus = 'termine';
                  //  });
                  //          }, icon: Icon(Icons.check_box,
                  //          color: Color(0xFF060030),)), 'Affaire Terminé'),
                           _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, HistoriquedfcPage.pageRoute);}, icon: Icon(Icons.history,
                          color:  Color(0xFF060030),)), 'Historique'),
                          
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
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 40.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              
                             
                            
                            
                             Padding(
                                            padding: const EdgeInsets.only(top: 8.0, right: 10.0, bottom: 10.0),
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
                              
                              
                            ],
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
                              padding: const EdgeInsets.only(left: 30.0, top: 20.0, bottom: 20.0),
                              child: Text(
                                'Mes contrats recu',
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
                          

    // 🔍 Filter based on search text
    final filteredcontrats = contrats.where((doc) {
      final entreprise = doc['entreprise'].toString().toLowerCase();
      final description = doc['description'].toString().toLowerCase();
      return entreprise.contains(_searchText) || description.contains(_searchText);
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
                                      ],
                                      rows: filteredcontrats.map((contrat) {
                                        final data = contrat.data() as Map<String, dynamic>;
 final isHighlighted = selectedStatus != null &&
      data.containsKey('ispaye') &&
      data['ispaye'] == selectedStatus;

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
                                                '${contrat['id']}',
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            DataCell(
                                                Container(
                                                  width: 220.0,
                                                  child: Text(
                                                    contrat['entreprise'],
                                                    style: TextStyle(
                                                      fontSize: 17.0,
                                                    ),
                                                  ),
                                                ),
                      
                      
                                              
                                            ),
                                            DataCell(Container(
                                              width: 510.0,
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
                                                message: 'paiement',
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.payment,
                                                    color: const Color.fromARGB(
                                                        255, 250, 130, 26),
                                                  ),
                                                  onPressed: () {
                                                   Navigator.pushNamed(context, CreerDossierPaiement.pageRoute);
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
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
                           Row(
                       //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                                     Padding(
                                       padding: const EdgeInsets.only(left:50.0),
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
                                                               'Entreprise',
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
                                                                 .collection('Entreprise')
                                                                 .orderBy('id')
                                                                 .snapshots(),
                                                             builder: (context, snapshot) {
                                                               if (!snapshot.hasData) return CircularProgressIndicator();
                                                               final payes = snapshot.data!.docs.reversed.toList();
                                    

    // 🔍 Filter based on search text
    final filteredpayes = payes.where((doc) {
      final nom = doc['nom'].toString().toLowerCase();
      final paiement = doc['paiement'].toString().toLowerCase();
      return nom.contains(_searchText) || paiement.contains(_searchText);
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
                                          'ID',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                                                       )),
                                                                       
                                                                       
                                                                       DataColumn(
                                            label: Text(
                                          'Nom',
                                          style: TextStyle(
                                            fontSize: 20.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                                                       )),
                                                                       DataColumn(
                                            label: Text(
                                          'Paiement',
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
                                                                     rows: filteredpayes.map((paye) {
                                                                      final data = paye.data() as Map<String, dynamic>;
                                                             final isPaye = data.containsKey('ispaye') ? data['ispaye'] : false;
                                                    
 final isHighlighted = selectedStatus != null &&
      data.containsKey('ispaye') &&
      data['ispaye'] == selectedStatus;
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
                                                '${paye['id']}',
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            
                                            DataCell(Container(
                                              width: 320.0,
                                              child: Text(
                                                paye['nom'],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 17.0,
                                                ),
                                              ),
                                            )),
                                            DataCell(Container(
                                              width: 300.0,
                                              child: Text(
                                                paye['paiement'],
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
                                                  color: const Color.fromARGB(255, 250, 130, 26),
                                                ),
                                                onPressed: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          Updatedfc(Id: paye.id),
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
                                                  color:const Color.fromARGB(255, 250, 130, 26),// const Color.fromARGB( 255, 250, 130, 26),
                                                ),
                                                onPressed: () async {
                                                   final data = paye.data() as Map<String, dynamic>;
                         // Archive to 'affaire_history'
        await FirebaseFirestore.instance.collection('affairedfc_history').add({
          ...data,
          'deletedAt': FieldValue.serverTimestamp(),
        });
                                                 await deleteDocumentAndReorder(
                              collectionName: 'Entreprise',
                              docIdToDelete: paye.id,
                              deletedId: paye['id'],
                            );
                            
                                                },
                                              ),
                                            ),
                                          ),
                                            
                                            DataCell(
                                              IconButton(
                                              icon: Icon(
                                                isPaye ?  Icons.check : Icons.close,
                                                 color:  const Color.fromARGB(
                                                          255, 250, 130, 26),
                                                ),
                                                onPressed: () => _toggleValidation(paye),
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
                            ],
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