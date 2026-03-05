import 'dart:convert';

class UserModel {
  final int identifiant;
  String _domicile;
  String _fullname;
  String _dateInscription;
  String _numberPhone;
  UserModel(
      {
        required this.identifiant,
        required String domicile,
        required String fullname,
        required String dateInscription,
        required String numberPhone,
      }
      ): _domicile=domicile,
        _fullname=fullname,
        _dateInscription=dateInscription,
        _numberPhone=numberPhone{
    _validationIdentifiant(identifiant);
    _validationDomicile(_domicile);
    _validationFullname(_fullname);
    _validationDateInscription(_dateInscription);
    _validationNumberPhone(_numberPhone);
  }
  static void _validationIdentifiant(int identifiant) {
    if(identifiant < 0){
      throw Exception("L'identifiant ne doit pas etre negatif");
    }
  }
  static void _validationDomicile(String domicile) {
    if (domicile.trim().isEmpty) {
      throw ArgumentError('Le domicile est obligatoire');
    }
  }
  static void _validationFullname(String nom) {
    if (nom.trim().isEmpty) {
      throw ArgumentError('Le nom est obligatoire');
    }
  }
  static void _validationDateInscription(String dateInscription) {
    if (dateInscription.trim().isEmpty) {
      throw ArgumentError("La date d'inscription est obligatoire");
    }
  }
  static void _validationNumberPhone(String numberPhone) {
    if (numberPhone.trim().isEmpty) {
      throw ArgumentError('Le numero de telephone est obligatoire');
    }
  }

  //Getters
  String get domicile => _domicile;
  String get fullname => _fullname;
  String get dateInscription => _dateInscription;
  String get numberPhone => _numberPhone;
  //Setters
  void mettreAJourFullName(String fullname) {
    _validationFullname(fullname);
    _fullname = fullname;
  }

  void mettreAJourDomicile(String domicile) {
    _validationDomicile(domicile);
    _domicile = domicile;
  }

  void mettreAJourDateInscription(String dateInscription) {
    _validationDateInscription(dateInscription);
    _dateInscription = dateInscription;
  }

  void mettreAJourNumberPhone(String numberPhone) {
    _validationNumberPhone(numberPhone);
    _numberPhone = numberPhone;
  }
}
