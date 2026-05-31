import 'package:authentification_app/screens/admin_page.dart';
import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/bienvenue.dart';
import 'package:authentification_app/screens/dam_page.dart';
import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/screens/dfc_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dpreg_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class UserPage extends StatefulWidget {
  const UserPage({super.key});
  static const String pageroute = 'user_page';

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
   @override
   void initState() {
    super.initState();
    _searchController.addListener(() {
    setState(() {
      _searchText = _searchController.text.trim().toLowerCase();
    });
  });
    
    }
  TextEditingController _searchController = TextEditingController();
  String _searchText = "";
  bool _isHovering = false;
  int sc = 0;
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height; //adjust to any screen size
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
        backgroundColor: Color(0xFF060030),
        title: Text('Gestion des utiliateurs',
        style: TextStyle(
          fontSize: 27.0,
          color: Colors.white,
        ),),
        leading: IconButton(onPressed: (){
          Navigator.pushNamed(context, AdminPage.pageRoute);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 30.0,
        color: Colors.white,),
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
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                   child: Material(
                      elevation: 10.0,
                      child: Container(
                        width: screenWidth * 0.165,
                        decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border(
                                right: BorderSide(color: Color(0xFF060030),//Color.fromARGB(231, 197, 197, 197),  
                                width: 1.5,),
                              ),
                              borderRadius: BorderRadius.circular(0),
                            ),
                        height: screenHeight* 1.4,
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
                                  'Program Manager',
                                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                                ),
                                
                              ],
                            ),
                          ),
                        ],
                                   ),
                                 ),
                       
                                 Divider(
                                   color: Color(0xFF060030),
                                 ),
                      
                      ExpansionTile(
                       leading: Icon(Icons.settings,
                       color: Color(0xFF060030),),
                       title: Text("Mon Profil"),
                       trailing: Icon(Icons.arrow_drop_down,
                       color: Color(0xFF060030),),
                       children: [
                         ListTile(
                           leading: Icon(Icons.badge,
                           color: Color(0xFF060030),),
                           title: Text("Nom: Saoudi"),
                         ),
                         ListTile(
                           leading: Icon(Icons.phone,
                           color: Color(0xFF060030),),
                           title: Text("Prenom: Houda"),
                         ),
                         ListTile(
                           leading: Icon(Icons.admin_panel_settings,
                          color:  Color(0xFF060030),),
                           title: Text("Rôle: ADMIN"), // or any info you want
                         ),
                       ],
                                     ),
                              //   _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.person, color: Color(0xFF060030),)), 'Mon profil'),
                                 _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, AdminPage.pageRoute);}, icon: Icon(Icons.dashboard_outlined, color: Color(0xFF060030),)), 'Tableau de Bord'),
                                 _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.description_rounded, color: Color(0xFF060030),)), 'Rapport'),
                                 _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.check_box, color: Color(0xFF060030),)), 'Validations'),
                                 _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.manage_accounts, color: Color(0xFF060030),)), 'Utilisateurs'),
                       
                                 // Menu Items
                                ExpansionTile(
                       leading: Icon(Icons.settings,
                       color: Color(0xFF060030),),
                       title: Text("Paramétres"),
                       trailing: Icon(Icons.arrow_drop_down,
                       color: Color(0xFF060030),),
                       children: [
                         ListTile(
                           leading: Icon(Icons.badge,
                           color: Color(0xFF060030),),
                           title: Text("DD: Blida"),
                         ),
                         ListTile(
                           leading: Icon(Icons.phone,
                           color: Color(0xFF060030),),
                           title: Text("Theme: Bleu"),
                         ),
                         ListTile(
                           leading: Icon(Icons.admin_panel_settings,
                          color:  Color(0xFF060030),),
                           title: Text("Rôle: ADMIN"), // or any info you want
                         ),
                       ],
                                     ),
                                     
                                 _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.description_outlined, color: Color(0xFF060030),)), 'Documents'),
                                 _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.help_center, color: Color(0xFF060030),)), 'Aide'),
                            
                                
                       
                                 _menuItem(IconButton(onPressed: (){Get.find<AuthController>().logout();}, icon: Icon(Icons.logout,
                                 color: Color(0xFF060030),)), 'Deconnexion'),
                                 
                       
                               
                       
                                 // Footer
                                 Padding(
                                   padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 8),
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
          
          
          
          
          
              
              
              
              
              
              
              
              
              
              
              
                SizedBox(
                  width: 50.0,
                ),
              
              
              
              
                     
              
              
              
              
              
              
              
              
              
              
              
              
              
              
              
              
                  SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                    
                      children: [
                                
                                
                                
                          
                          
                        
                      
                                
                                
                                
                    if (sc==0) ...[
                                
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                                
                                
                                
                                
                                
                             
                              Padding(
                                  padding: const EdgeInsets.only(top: 20.0, left: 0.0, bottom: 20.0,),
                                  child: SizedBox(
                                    width: 250,
                                    child: TextField(
                                      controller: _searchController,
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: Colors.white,
                                        hintText: 'Rechercher un utilisateurs...',
                                        prefixIcon: Icon(Icons.search),
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                      ),
                                    ),
                                  ),
                                ),
                                
                                
                                
                                
                                
                                
                                
                                
                                
                               SizedBox(
                                width: 490.0,
                              ),
                                
                                
                                
                                
                                
                                
                                
                                
                                
                              Padding(
                                padding: const EdgeInsets.only(right: 0.0),
                                child: FloatingActionButton.extended(
                                  onPressed: () {
                                    setState(() {
                                      Navigator.pushNamed(
                                          context, BienvenuePage.pageRoute);
                                    });
                                  },
                                  icon: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                  ),
                                  label: const Text(
                                    'Ajouter un membre',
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
                                
                                
                                
                                
                                
                                
                          
                                
                          Material(
                            elevation: 10,
                            child: Container(
                              height: screenHeight * 0.83,
                              width: screenWidth * 0.77,
                             decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    border: Border.all(
                            color: //Color.fromARGB(231, 197, 197, 197),
                            const Color.fromARGB(255, 250, 130, 26),
                            width: 1.5,
                                                    ),
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                              child:
                               StreamBuilder<QuerySnapshot>(
                                    stream: FirebaseFirestore.instance.collection('Users').orderBy('id').snapshots(),
                                    builder: (context, snapshot) {
                                                if (!snapshot.hasData) return CircularProgressIndicator();
                                                final users = snapshot.data!.docs.reversed.toList();
                                              // 🔍 Filter based on search text
    final filteredusers = users.where((doc) {
      final name = doc['name'].toString().toLowerCase();
      final mobile = doc['mobile'].toString().toLowerCase();
      final email = doc['email'].toString().toLowerCase();
      final role = doc['role'].toString().toLowerCase();
      return name.contains(_searchText) || mobile.contains(_searchText) || email.contains(_searchText) || role.contains(_searchText);
    }).toList();
                                                return Container(
                                                  height: 400.0,
                                                  child: SingleChildScrollView( 
                                  scrollDirection: Axis.vertical,
                                  child: DataTable(
                                     decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                              color: const Color.fromARGB(255, 250, 130, 26)),
                                         
                                        ),
                                      ),
                                    columnSpacing: 20,
                                    columns: const [
                                                DataColumn(label: Text('ID',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('name',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('mobile',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('email',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('Role',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                                DataColumn(label: Text('',
                                                style: TextStyle(
                                                  fontSize: 20.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                )),
                                     
                                    ],
                                    rows: filteredusers.map((user) {
                                                return DataRow(
                                                  cells: [
                                                    DataCell(Text(user['id'],
                                                    style: TextStyle(
                                                  fontSize: 17.0,),
                                                    )),
                                                    DataCell(Text(user['name'],
                                                    style: TextStyle(
                                                  fontSize: 17.0,),
                                                    )),
                                                   DataCell(Text('${user['mobile']}',
                                                    style: TextStyle(
                                                  fontSize: 17.0,),
                                                    )),
                                                    DataCell(Container(
                            width: 150.0,
                            child: Text(user['email'],
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                          fontSize: 17.0,),
                            ),
                                                    )),
                                                    DataCell(Container(
                            width: 150.0,
                            child: Text(user['role'],
                            overflow: TextOverflow.ellipsis,
                                                     // trimMode: TrimMode.Line,
                                                     // trimLines: 1,
                                                     // colorClickableText: Colors.pink,
                                                     // trimCollapsedText: 'voir plus',
                                                     // trimExpandedText: 'voir moins',
                            
                            style: TextStyle(
                                          fontSize: 17.0,),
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
                                                                Update(Id: user.id),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                     DataCell(
                            Tooltip(
                            message: 'consulter',
                              child: IconButton(
                                icon: Icon(Icons.login),
                                color: const Color.fromARGB(255, 250, 130, 26),
                            
                                onPressed: () {
                                  if(user['role']=='  DISTRICT'){
                                    Navigator.pushNamed(context, DistrictPage.pageRoute);
                                  }
                                  if(user['role']=='  DTE'){
                                    Navigator.pushNamed(context, DtePage.pageRoute);
                                  }
                                  if(user['role']=='  DPREG'){
                                    Navigator.pushNamed(context, DpregPage.pageRoute);
                                  }
                                  if(user['role']=='  DEET'){
                                    Navigator.pushNamed(context, DeetPage.pageRoute);
                                  }
                                  if(user['role']=='  DAM'){
                                    Navigator.pushNamed(context, DamPage.pageRoute);
                                  }
                                  if(user['role']=='  DFC'){
                                    Navigator.pushNamed(context, DfcPage.pageRoute);
                                  }
                                },
                              ),
                            ),
                                                     ),
                                                     DataCell(
                            Tooltip(
                            message: 'supprimer',
                              child: IconButton(
                              icon: Icon(Icons.delete),
                              color: const Color.fromARGB(255, 250, 130, 26),
                                onPressed: () {
                                   FirebaseFirestore.instance
                                      .collection('Users')
                                      .doc(user.id)
                                      .delete();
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
                            ),
                          ),
                        ],
                      ),
                    ],
                                
                                
                    
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                    if(sc==1) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Admins'),
                                
                                
                                
                                
                                
                           Container(
                            height: screenHeight,
                            width: screenWidth * 0.777,
                            color: Colors.red,
                          ),
                        ],
                      ),
                                
                    ],
                                
                                
                                
                                
                                
                    
                                   ],
                    ),
                  ),
                ],
              ),
            ],
          ),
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
   Widget _buildLegendItem({required Color color, required String label}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 6),
          Text(label),
        ],
      ),
    );
  }
  
}