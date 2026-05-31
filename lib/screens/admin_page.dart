import 'package:authentification_app/screens/auth_cotroller.dart';
import 'package:authentification_app/screens/charts.dart';
import 'package:authentification_app/screens/deet_page.dart';
import 'package:authentification_app/screens/dfc_page.dart';
import 'package:authentification_app/screens/district_page.dart';
import 'package:authentification_app/screens/dpreg_page.dart';
import 'package:authentification_app/screens/dte_page.dart';
import 'package:authentification_app/screens/update.dart';
import 'package:authentification_app/screens/user_page.dart';
import 'package:authentification_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:authentification_app/globals.dart' as globals;

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});
  static const String pageRoute = 'admin_page';

  @override
  State<AdminPage> createState() => _AdminPageState();
}


class _AdminPageState extends State<AdminPage> {
   final List<String> months = ['Oct', 'Nov', 'Dec', 'Jan', 'Feb', 'Mar'];
  final List<double> outpatients = [20, 17, 25, 20, 31, 26]; //valider
  final List<double> inpatients = [5, 3, 10, 10, 13, 9];  //refuser
  bool _hovering1 = false;
  bool _hovering2 = false;
  bool _hovering3 = false;
  bool _hovering4 = false;
  bool _hovering5 = false;
  bool _hovering6 = false;
  int sc = 0;
  String email = 'saoudihouda524@gmail.com';
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height; //adjust to any screen size
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
        backgroundColor: Color(0xFF060030),
        title: Text('Admin - Tableau de bord',
        style: TextStyle(
          fontSize: 27.0,
          color: Colors.white,
        ),),
        leading: Icon(Icons.supervisor_account_outlined,
        size: 30.0,
        color: Colors.white,
        ),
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
        scrollDirection: Axis.vertical,
        child: Column(
               //   mainAxisAlignment: MainAxisAlignment.spaceAround,
          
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
                               _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.dashboard_outlined, color: Color(0xFF060030),)), 'Tableau de Bord'),
                               _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.description_rounded, color: Color(0xFF060030),)), 'Rapport'),
                               _menuItem(IconButton(onPressed: (){}, icon: Icon(Icons.check_box, color: Color(0xFF060030),)), 'Validations'),
                               _menuItem(IconButton(onPressed: (){Navigator.pushNamed(context, UserPage.pageroute);}, icon: Icon(Icons.manage_accounts, color: Color(0xFF060030),)), 'Utilisateurs'),
                     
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
        
        
        
        
        
        
        
        
        
        
        
        
        
             SingleChildScrollView(
              scrollDirection: Axis.vertical,
               child: Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Container(
                  width: screenWidth * 0.80,
                  height: screenHeight * 1.6,
                   child: SingleChildScrollView(
                     child: Column(
                                  //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      
                           //first row
                          
                           
                           Padding(
                             padding: const EdgeInsets.only(right: 20.0),
                             child: Container(
                              width: 1000.0,
                              height: 250.0,
                              decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5,
                                    ),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                               child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                 child: Column(
                              //    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                   children: [
                                   
                                    
                                   
                                   
                                   
                                     SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                       child: Padding(
                                         padding: const EdgeInsets.only(right: 0.0),
                                         child: Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                         
                                          children: [
                                            //first child
                                                            
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                
                                                  Padding(
                                                                   padding: const EdgeInsets.only(top: 0.0),
                                                                   child: MouseRegion(
                                                                     cursor: SystemMouseCursors.click,
                                                                     onEnter: (_) => setState(() => _hovering1 = true),
                                                                     onExit: (_) => setState(() => _hovering1 = false),
                                                                     child: AnimatedScale(
                                                                                      scale: _hovering1 ? 1.1 : 1.0,
                                                                                      duration: const Duration(milliseconds: 400),
                                                                                      curve: Curves.easeInOut,
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.only(left: 10.0),
                                                                                        child: Container(
                                                  width:130.0,
                                                  height: 130,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    border: Border.all(
                                                      color: const Color.fromARGB(255, 250, 130, 26),
                                                      width: 1.5,
                                                    ),
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                       Icon(Icons.lock_clock,
                                                       size: 50.0,
                                                       color: const Color.fromARGB(255, 250, 130, 26),),
                                                       
                                                      Column(
                                                                                         //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                        children: [
                                                          Padding(
  padding: const EdgeInsets.only(top: 29.0),
  child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance
        .collection('Stats')
        .doc('affaires')
        .snapshots(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Text('Erreur', style: TextStyle(color: Colors.red));
      }

      if (!snapshot.hasData || !snapshot.data!.exists) {
        return Text('Chargement...');
      }

      final data = snapshot.data!.data() as Map<String, dynamic>;
      final int total = data['total'] ?? 0;

      return TweenAnimationBuilder<int>(
        tween: IntTween(begin: 0, end: total),
        duration: Duration(seconds: 1),
        builder: (context, value, child) {
          return Text(
            '$value',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(231, 212, 100, 20),
            ),
          );
        },
      );
    },
  ),
),

                                                          Padding(
                                                            padding: const EdgeInsets.only(bottom: 20.0),
                                                            child: Text('Affaires\nTotales',
                                                            style: TextStyle(
                                                              fontSize: 15.0,
                                                              fontWeight: FontWeight.bold,
                                                            ),),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                                                        ),
                                                                                      ),
                                                                     ),
                                                                   ),
                                                                 ),
                                               
                                                            
                                                            
                                                            
                                                            
                                                  SizedBox(
                                                    width: 20.0,
                                                  ),       
                                                            
                                                            
                                                            
                                                            
                                            //second child
                                            Padding(
                                                             padding: const EdgeInsets.only(top: 0.0),
                                                             child: MouseRegion(
                                                               cursor: SystemMouseCursors.click,
                                                               onEnter: (_) => setState(() => _hovering2 = true),
                                                               onExit: (_) => setState(() => _hovering2 = false),
                                                               child: AnimatedScale(
                                                                                scale: _hovering2 ? 1.1 : 1.0,
                                                                                duration: const Duration(milliseconds: 400),
                                                                                curve: Curves.easeInOut,
                                                                                child: Container(
                                                                                  width:130.0,
                                                                                  height: 130,
                                                                                  decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: const Color.fromARGB(255, 38, 130, 41),
                                              width: 1.5,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                                                                  ),
                                                                                  child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                               Icon(Icons.task_alt,
                                               size: 40.0,
                                               color: const Color.fromARGB(255, 38, 130, 41),),
                                               
                                              Column(
                                                                                 //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Padding(
  padding: const EdgeInsets.only(top: 29.0),
  child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance
        .collection('Stats')
        .doc('affaires')
        .snapshots(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Text('Erreur', style: TextStyle(color: Colors.red));
      }

      if (!snapshot.hasData || !snapshot.data!.exists) {
        return Text('Chargement...');
      }

      final data = snapshot.data!.data() as Map<String, dynamic>;
      final int valide = data['valide'] ?? 0;
      return TweenAnimationBuilder<int>(
        tween: IntTween(begin: 0, end: valide),
        duration: Duration(seconds: 1),
        builder: (context, value, child) {
          return Text(
            '$value',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(231, 212, 100, 20),
            ),
          );
        },
      );
    },
  ),
),
                                                  Padding(
                                                    padding: const EdgeInsets.only(bottom: 20.0),
                                                    child: Text('Affaires\nValidées',
                                                    style: TextStyle(
                                                      fontSize: 15.0,
                                                      fontWeight: FontWeight.bold,
                                                    ),),
                                                  ),
                                                ],
                                              ),
                                            ],
                                                                                  ),
                                                                                ),
                                                               ),
                                                             ),
                                                           ),
                                                            
                                                            
                                                            
                                                            
                                                     SizedBox(
                                                      width: 20.0,
                                                     ),       
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                            //third child
                                            
                                            Padding(
                                                             padding: const EdgeInsets.only(top: 0.0),
                                                             child: MouseRegion(
                                                               cursor: SystemMouseCursors.click,
                                                               onEnter: (_) => setState(() => _hovering3 = true),
                                                               onExit: (_) => setState(() => _hovering3 = false),
                                                               child: AnimatedScale(
                                                                                scale: _hovering3 ? 1.1 : 1.0,
                                                                                duration: const Duration(milliseconds: 400),
                                                                                curve: Curves.easeInOut,
                                                                                child: Container(
                                                                                  width: 130.0,
                                                                                  height: 130,
                                                                                  decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: const Color.fromARGB(255, 250, 26, 26),
                                              width: 1.5,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                                                                  ),
                                                                                  child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                               Icon(Icons.delete,
                                               size: 40.0,
                                               color: const Color.fromARGB(255, 250, 26, 26),),
                                               
                                              Column(
                                                                                 //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Padding(
  padding: const EdgeInsets.only(top: 29.0),
  child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance
        .collection('Stats')
        .doc('affaires')
        .snapshots(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Text('Erreur', style: TextStyle(color: Colors.red));
      }

      if (!snapshot.hasData || !snapshot.data!.exists) {
        return Text('Chargement...');
      }

      final data = snapshot.data!.data() as Map<String, dynamic>;
      final int refusees = data['refusees'] ?? 0;

      return TweenAnimationBuilder<int>(
        tween: IntTween(begin: 0, end: refusees),
        duration: Duration(seconds: 1),
        builder: (context, value, child) {
          return Text(
            '$value',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(231, 212, 100, 20),
            ),
          );
        },
      );
    },
  ),
),
                                                  Padding(
                                                    padding: const EdgeInsets.only(bottom: 20.0,),
                                                    child: Text('Affaires\nRefusées',
                                                    style: TextStyle(
                                                      fontSize: 15.0,
                                                      fontWeight: FontWeight.bold,
                                                    ),),
                                                  ),
                                                ],
                                              ),
                                            ],
                                                                                  ),
                                                                                ),
                                                               ),
                                                             ),
                                                           ),

                                                   SizedBox(
                                                    width: 20.0,
                                                   ),

                                                           
                                            Padding(
                                                             padding: const EdgeInsets.only(top: 0.0),
                                                             child: MouseRegion(
                                                               cursor: SystemMouseCursors.click,
                                                               onEnter: (_) => setState(() => _hovering4 = true),
                                                               onExit: (_) => setState(() => _hovering4 = false),
                                                               child: AnimatedScale(
                                                                                scale: _hovering4 ? 1.1 : 1.0,
                                                                                duration: const Duration(milliseconds: 400),
                                                                                curve: Curves.easeInOut,
                                                                                child: Container(
                                                                                  width: 130.0,
                                                                                  height: 130.0,
                                                                                  decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: const Color(0xFF060030),
                                              width: 1.5,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                                                                  ),
                                                                                  child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                               Icon(Icons.watch_later,
                                               size: 40.0,
                                               color: const Color(0xFF060030),),
                                               
                                              Column(
                                                                                 //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Padding(
  padding: const EdgeInsets.only(top: 29.0),
  child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance
        .collection('Stats')
        .doc('affaires')
        .snapshots(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Text('Erreur', style: TextStyle(color: Colors.red));
      }

      if (!snapshot.hasData || !snapshot.data!.exists) {
        return Text('Chargement...');
      }

      final data = snapshot.data!.data() as Map<String, dynamic>;
      final int coursattente = data['coursattente'] ?? 0;

      return TweenAnimationBuilder<int>(
        tween: IntTween(begin: 0, end: coursattente),
        duration: Duration(seconds: 1),
        builder: (context, value, child) {
          return Text(
            '$value',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(231, 212, 100, 20),
            ),
          );
        },
      );
    },
  ),
),
                                                  Padding(
                                                    padding: const EdgeInsets.only(bottom: 20.0,),
                                                    child: Text('Affaires\n En attente',
                                                    style: TextStyle(
                                                      fontSize: 15.0,
                                                      fontWeight: FontWeight.bold,
                                                    ),),
                                                  ),
                                                ],
                                              ),
                                            ],
                                                                                  ),
                                                                                ),
                                                               ),
                                                             ),
                                                           ),
                                         
                                               ],
                                              ),
                                         
                                         
                                              SizedBox(
                                                width: 20.0,
                                              ),
                                                            
                                               
                                                            
                                                        
                                                            
                                             Container(
                                                width: 390.0,
                                                height: 235.0,
                                                decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 1.5,
                                              ),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                                child: Card(
                                               elevation: 0,
                                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                               child: Padding(
                                                 padding: const EdgeInsets.all(16.0),
                                                 child: Column(
                                                   crossAxisAlignment: CrossAxisAlignment.start,
                                                   children: [
                                                    
                                                     SizedBox(height: 4),
                                                     Text("Affaires realisées cette année"),
                                                     SizedBox(height: 20),
                                                     AspectRatio(
                                                       aspectRatio: 2.4,
                                                       child: LineChart(
                                                         LineChartData(
                                                           titlesData: FlTitlesData(
                                                             leftTitles: AxisTitles(
                                                               sideTitles: SideTitles(
                                                                 showTitles: true,
                                                                 reservedSize: 30,
                                                                 interval: 1,
                                                               ),
                                                             ),
                                                             bottomTitles: AxisTitles(
                                                               sideTitles: SideTitles(
                                                                 showTitles: true,
                                                                 reservedSize: 30,
                                                                 getTitlesWidget: (value, meta) {
                                                                   switch (value.toInt()) {
                                                                     case 0:
                                                                       return Text("Jan");
                                                                     case 1:
                                                                       return Text("Fev");
                                                                     case 2:
                                                                       return Text("Mar");
                                                                     case 3:
                                                                       return Text("Avr");
                                                                       case 4:
                                                                       return Text("Mai");
                                                                       case 5:
                                                                       return Text("Jui");
                                                                       case 6:
                                                                       return Text("Juil");
                                                                            
                                                                     default:
                                                                       return Text("");
                                                                   }
                                                                 },
                                                               ),
                                                             ),
                                                             rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                                             topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                                           ),
                                                           borderData: FlBorderData(
                                                             show: true,
                                                             border: Border.all(color: Colors.black12),
                                                           ),
                                                           gridData: FlGridData(show: true),
                                                           lineBarsData: [
                                                             LineChartBarData(
                                                               isCurved: false,
                                                               color: Colors.blue,
                                                               barWidth: 2,
                                                               dotData: FlDotData(show: true),
                                                               spots: [
                                                                FlSpot(0, 4),
                                                                FlSpot(1, 6),
                                                                FlSpot(2, 3),
                                                                FlSpot(3, 5),
                                                                FlSpot(4, 2),
                                                                FlSpot(5, 6),
                                                                FlSpot(6, 1),
                                                                            
                                                                
                                                               ],
                                                             ),
                                                           ],
                                                           minY: 0,
                                                           maxY: 6,
                                                         ),
                                                       ),
                                                     ),
                                                   ],
                                                 ),
                                               ),
                                             ),
                                              ),               
                                          ],
                                         ),
                                       ),
                                     ),
                                   ],
                                 ),
                                 
                               ),
                               
                             ),
                           ),
                     
                     
                             
                     
                     
                     
                     SizedBox(
                      height: 10.0,
                     ),
                     
                     
                           //second row
                          Row(
                     
                            children: [
                              //first child
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Container(
                                  width: 500,
                                  height: 350,
                                  decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(0),
                              ),
                                  child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                          // Chart Title
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 16.0, top: 16.0, left: 10.0),
                                            child: Text(
                                              'Affaire refusées vs. Affaires validées',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                          
                                          // Chart itself
                                           AspectRatio(
                       aspectRatio: 2.5,
                       child: Padding(
                         padding: const EdgeInsets.only(left: 7.0),
                         child: BarChart(
                           BarChartData(
                                  alignment: BarChartAlignment.start,
                                   groupsSpace: 50.0,
                                   maxY: 35,
                                   barTouchData: BarTouchData(
                       enabled: false, // disables all interaction + tooltips
                                   ),
                                   titlesData: FlTitlesData(
                       leftTitles: AxisTitles(
                         sideTitles: SideTitles(
                           showTitles: true,
                           reservedSize: 25,
                           interval: 5,
                           getTitlesWidget: (value, _) =>
                                     Text('${value.toInt()}'),
                         ),
                       ),
                       bottomTitles: AxisTitles(
                         sideTitles: SideTitles(
                           showTitles: true,
                           getTitlesWidget: (value, _) {
                                   int index = value.toInt();
                                   return Text(
                                     index >= 0 && index < months.length
                        ? months[index]
                        : '',
                                     style: TextStyle(fontWeight: FontWeight.bold),
                                   );
                           },
                           reservedSize: 25,
                           interval: 100,
                         ),
                       ),
                                   ),
                                   barGroups: List.generate(months.length, (i) {
                       return BarChartGroupData(
                         x: i,
                         barRods: [
                           BarChartRodData(
                                   toY: inpatients[i],
                                   width: 8,
                                   color: const Color.fromARGB(255, 250, 130, 26),
                                   borderRadius: BorderRadius.circular(4),
                           ),
                           BarChartRodData(
                                   toY: outpatients[i],
                                   width: 8,
                                   color: Color(0xFF060030),
                                   borderRadius: BorderRadius.circular(4),
                           ),
                         ],
                       );
                                   }),
                                   gridData: FlGridData(show: true),
                                   borderData: FlBorderData(show: false),
                           ),
                         ),
                       ),
                                   ),
                                   
                                          
                                          SizedBox(height: 16),
                                          
                                          // Legend
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              _buildLegendItem(color: const Color.fromARGB(255, 250, 130, 26), label: 'Affaires refusées '),
                                              SizedBox(width: 12),
                                              _buildLegendItem(color: Color(0xFF060030), label: 'Affaires validées'),
                                            ],
                                          ),
                                                ],
                                              ),
                                ),
                              ),
                     
                     
                     
                     
                            
                                   
                                   
                                   
                                   
                                   
                                   
                           
                     
                     
                     
                     
                     
                     
                     
                              //second child
                              Container(
                                width: 500.0,
                                height: 350,
                                decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(0),
                              ),
                              child:  Column(
                                children: [
                                   Padding(
                                            padding: const EdgeInsets.only(bottom: 16.0, top: 16.0, left: 10.0),
                                            child: Text(
                                              'Affaires par type',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                   
                                   
                                   
                                  Container(
                                    width: 200,
                                    height: 200,
                                    child: PieChart(
                                    
                                                              PieChartData(
                                    sections: [
                                      PieChartSectionData(
                                        value: 45,
                                        title: '',
                                        radius: 20,
                                        color: Color(0xFF060030),
                                        titleStyle: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      PieChartSectionData(
                                        value: 35,
                                        title: '',
                                        radius: 20,
                                        color: const Color.fromARGB(255, 250, 130, 26),
                                      ),
                                      PieChartSectionData(
                                        value: 25,
                                        title: '',
                                        radius: 20,
                                        color: const Color.fromARGB(255, 39, 39, 196),
                                      ),
                                      PieChartSectionData(
                                        value: 25,
                                        title: '',
                                        radius: 20,
                                        color: const Color.fromARGB(255, 208, 208, 212),
                                      ),
                                    ],
                                                              ),
                                                            ),
                                   
                                                            
                                  ),
                                  SizedBox(height: 10),
                                          
                                          // Legend
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                              _buildLegendItem(color: Color(0xFF060030), label: 'Réclamations '),
                                              SizedBox(width: 12),
                                              _buildLegendItem(color: const Color.fromARGB(255, 250, 130, 26), label: 'Amélioration du réseau'),
                                                ]
                                              ),
                                   
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                              _buildLegendItem(color: const Color.fromARGB(255, 39, 39, 196), label: 'Chutes de tensions'),
                                              _buildLegendItem(color: const Color.fromARGB(255, 208, 208, 212), label: 'Affaires HTA'),
                                                ]
                                              ),
                                            ],
                                          ),
                                ],
                              ),
                              ),
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                              //third child
                              Container(),
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                            ],
                          ),
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                           //third child
                     
                           Row(
                            children: [
                              //first child
                               Container(),
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                              //second child
                              Container(),
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                     
                              //third child
                              Container(),
                     
                     
                     
                     
                     
                     
                            ],
                           ),
                     
                        
                     
                     
                     
                     
                      ],
                     
                     
                     
                     
                     
                                 ),
                   ),
                 ),
               ),
             ),
        
        
              ],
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