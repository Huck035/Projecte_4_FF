// ignore_for_file: unnecessary_null_comparison

import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:digimon/finalfantasy_monstermodel.dart';

class FinalFantasy {
  final String name;
  String? imageUrl;
  String? apiname;
  String? platformFF;
  String? releaseYearFF;
  String? gameNameFF;
  int? gameId;
  List<Monster> bosses = [];

  int rating = 10;

  FinalFantasy(this.name);

  Future getImageUrl() async {
    if (imageUrl != null) {
      return;
    }

    HttpClient http = HttpClient();
    try {
      apiname = name.toLowerCase();

      var uri = Uri.https('moogleapi.com', '/api/games');
      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();

      Map data = json.decode(responseBody);
      List items = data["items"];

      var game = items.firstWhere(
        (g) => g["name"].toString().toLowerCase() == name.toLowerCase(),
      );

      imageUrl = game["imageUrl"];
      platformFF = game["platform"];
      releaseYearFF = game["releaseYear"].toString();
      gameNameFF = game["name"];
      gameId = game["id"];
      //print(levelDigimon);
    } catch (exception) {
      //print(exception);
    }
  }

  Future getBosses() async {
    if (gameId == null) {
      await getImageUrl();
    }
    if (gameId == null || bosses.isNotEmpty) {
      return;
    }
    bosses = await Monster.fetchBosses(gameId!, gameNameFF ?? name);
  }
}
