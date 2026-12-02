import 'dart:convert';
import 'dart:io';
import 'dart:async';

class Monster {
  final String name;
  String? imageUrl;
  String? location;
  String? gameName;

  Monster({required this.name, this.imageUrl, this.location, this.gameName});

  factory Monster.fromJson(Map json) {
    return Monster(
      name: json["name"].toString(),
      imageUrl: json["imageUrl"],
      location: json["location"],
      gameName: json["gameName"],
    );
  }

  // Devuelve los bosses de un juego. Si algo falla, devuelve lista vacía.
  static Future<List<Monster>> fetchBosses(int gameId, String gameName) async {
    HttpClient http = HttpClient();
    try {
      var uri = Uri.https('moogleapi.com', '/api/monsters', {
        'gameId': '$gameId',
        'category': 'Boss',
        'pageSize': '100',
      });
      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();

      Map data = json.decode(responseBody);
      List items = data["items"];

      return items
          .where((m) =>
              m["category"] == "Boss" &&
              m["gameName"].toString().toLowerCase() == gameName.toLowerCase())
          .map((m) => Monster.fromJson(m))
          .toList();
    } catch (exception) {
      //print(exception);
      return [];
    }
  }
}