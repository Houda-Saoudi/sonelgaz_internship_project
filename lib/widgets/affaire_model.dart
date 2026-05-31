class AffaireModel {
  final int id;
  final String titre;
  final String description;
  final String status;

  AffaireModel({ required this.id, required this.titre, required this.description, required this.status});

  Map<String,dynamic> toMap(){
    return {
      'id':id,
      'titre':titre,
      'description':description,
      'status':status,

    };
  }
  factory AffaireModel.fromMap(Map<String,dynamic>map){
    return AffaireModel(id: map['id'], titre: map['titre'], description: map['description'], status: map['status']);
  }
}