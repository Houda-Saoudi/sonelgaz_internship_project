import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HistoriquedamPage extends StatelessWidget {
  const HistoriquedamPage
({super.key});
  static const pageRoute = 'historiquedam_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back),
        iconSize: 32.0,
        color: Colors.white,),
        title: Text(
          'Historique des contrats',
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
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('affairedam_history')
            .orderBy('deletedAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(child: Text('Aucun contrat archivée'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final contrat = docs[index].data() as Map<String, dynamic>;

              final deletedAt = contrat['deletedAt'] != null
                  ? (contrat['deletedAt'] as Timestamp).toDate()
                  : null;

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    '',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text('id : ${contrat['id'] ?? 'N/A'}'),
                      Text('entreprise : ${contrat['entreprise'] ?? 'N/A'}'),
                      Text('Description : ${contrat['description'] ?? 'N/A'}'),
                      if (deletedAt != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            'Supprimé le : ${deletedAt.toLocal().toString().split('.').first}',
                            style: TextStyle(color: Colors.red[700]),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
