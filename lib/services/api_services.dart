// api_services.dart — tout ce qui touche aux appels réseau est ici

import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  // async + Future : la réponse peut mettre du temps, donc on attend avec await
  static Future<dynamic> getData(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // le body est une String en JSON, jsonDecode la transforme en Map / List
        final value = jsonDecode(response.body);
        return value;
      } else {
        // pas 200 : je lève une exception avec le code et la raison
        throw Exception(
          'Code ${response.statusCode} : ${response.reasonPhrase}',
        );
      }
    } catch (e, stackTrace) {
      // pour l'instant je print et je renvoie null, à revoir
      print('Erreur : $e');
      print(stackTrace);
      return null;
    }
  }
}
