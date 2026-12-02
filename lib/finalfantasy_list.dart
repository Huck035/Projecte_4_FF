import 'package:digimon/finalfantasy_card.dart';
import 'package:flutter/material.dart';
import 'package:digimon/finalfantasy_model.dart';

class FinalFantasyList extends StatelessWidget {
  final List<FinalFantasy> finalfantasys;
  const FinalFantasyList(this.finalfantasys, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    return ListView.builder(
      itemCount: finalfantasys.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return FinalFantasyCard(finalfantasys[int]);
      },
    );
  }
}
