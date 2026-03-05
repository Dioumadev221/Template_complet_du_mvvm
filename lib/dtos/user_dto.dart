class UserDto {
  final int id;
  final String adresse;
  final String nomComplet;
  final String dateInscription;
  final String numeroTelephone;
  UserDto({
    required this.id,
    required this.adresse,
    required this.nomComplet,
    required this.dateInscription,
    required this.numeroTelephone,
  });
  factory UserDto.fromJson(Map <String,dynamic> json){
    return UserDto(
      id: json['id'],
      adresse:json['adresse'],
      nomComplet:json['nomComplet'],
      dateInscription:json['dateInscription'],
      numeroTelephone:json['numeroTelephone'],
    );
  }
  Map<String,dynamic> toJson() {
    return {
      'id':id,
      'adresse':adresse,
      'nomComplet':nomComplet,
      'dateInscription':dateInscription,
      'numeroTelephone':numeroTelephone,

    };
  }
}
