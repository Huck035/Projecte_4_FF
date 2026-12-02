import 'package:digimon/finalfantasy_model.dart';
import 'package:flutter/material.dart';

class FinalFantasyBossesPage extends StatefulWidget {
  final FinalFantasy finalfantasy;
  const FinalFantasyBossesPage(this.finalfantasy, {super.key});

  @override
  State<FinalFantasyBossesPage> createState() => _FinalFantasyBossesPageState();
}

class _FinalFantasyBossesPageState extends State<FinalFantasyBossesPage> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    loadBosses();
  }

  Future<void> loadBosses() async {
    await widget.finalfantasy.getBosses();
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  Widget get content {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final bosses = widget.finalfantasy.bosses;

    if (bosses.isEmpty) {
      return const Center(
        child: Text('No bosses found',
            style: TextStyle(color: Colors.black, fontSize: 20.0)),
      );
    }

    return ListView.builder(
      itemCount: bosses.length,
      itemBuilder: (context, index) {
        final boss = bosses[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage:
                boss.imageUrl != null ? NetworkImage(boss.imageUrl!) : null,
            child: boss.imageUrl == null ? const Text('?') : null,
          ),
          title: Text(boss.name, style: const TextStyle(color: Colors.black)),
          subtitle: Text(boss.location ?? 'Unknown location',
              style: const TextStyle(color: Colors.black54)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFABCAED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B479E),
        title: Text('Bosses of ${widget.finalfantasy.name}'),
      ),
      body: content,
    );
  }
}