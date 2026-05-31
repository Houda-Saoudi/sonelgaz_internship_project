import 'package:authentification_app/screens/district_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class Affairedpreg extends StatelessWidget {
  const Affairedpreg({super.key});
  static const pageRoute = 'affairedpreg_page';
  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return 'N/A';

    try {
      DateTime dateTime;

      if (timestamp is Timestamp) {
        dateTime = timestamp.toDate();
      } else if (timestamp is int) {
        dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
      } else if (timestamp is DateTime) {
        dateTime = timestamp;
      } else {
        return 'Format inconnu';
      }

      return DateFormat("MMMM d, y 'at' hh:mm:ss a").format(dateTime.toLocal());
    } catch (e) {
      return 'Erreur date';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(231, 237, 237, 237),
      appBar: AppBar(
        toolbarHeight: 60.0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          iconSize: 32.0,
          color: Colors.white,
        ),
        title: Text(
          'Affaires',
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
                image: DecorationImage(
                  image: AssetImage('images/sonelgaz.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('AffaireHTA')
            .orderBy('date_deb_aff', descending: true)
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
            return Center(child: Text('Aucune affaire pour l\'instant'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final affaire = docs[index].data() as Map<String, dynamic>;

              final createdAt = affaire['date_deb_aff'] != null
                  ? (affaire['date_deb_aff'] as Timestamp).toDate()
                  : null;
              final completedAt = affaire['date_fin_aff'] != null
                  ? (affaire['date_fin_aff'] as Timestamp).toDate()
                  : null;

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    affaire['titre'] ?? 'Sans titre',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text('id : ${affaire['id'] ?? 'N/A'}'),
                      Text('titre : ${affaire['titre'] ?? 'N/A'}'),
                      Text('Type : ${affaire['type'] ?? 'N/A'}'),
                      Text('Description : ${affaire['description'] ?? 'N/A'}'),
                      Text('Statut : ${affaire['status'] ?? 'N/A'}'),
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          'Crée le : ${_formatDate(createdAt)}',
                          style: TextStyle(color: Colors.red[700]),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          'Terminé le : ${_formatDate(completedAt)}',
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
