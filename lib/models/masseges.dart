import '../constants.dart';

class Massages {
  final String message;
  final String id;
  Massages(this.message, this.id);
  factory Massages.fromJson(jsondata) {
    return Massages(jsondata[kmessage], jsondata['id'] ?? '');
  }
}
