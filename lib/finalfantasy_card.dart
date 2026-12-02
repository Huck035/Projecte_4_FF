import 'package:digimon/finalfantasy_model.dart';
import 'package:digimon/finalfantasy_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:digimon/finalfantasy_bosses_page.dart';

class FinalFantasyCard extends StatefulWidget {
  final FinalFantasy finalfantasy;

  const FinalFantasyCard(this.finalfantasy, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _FinalFantasyCardState createState() => _FinalFantasyCardState(finalfantasy);
}

class _FinalFantasyCardState extends State<FinalFantasyCard> {
  FinalFantasy finalfantasy;
  String? renderUrl;

  _FinalFantasyCardState(this.finalfantasy);

  @override
  void initState() {
    super.initState();
    renderFFPic();
  }

  Widget get finalfantasyImage {
    var finalfantasyAvatar = Hero(
      tag: finalfantasy,
      child: Container(
        width: 100.0,
        height: 100.0,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
                fit: BoxFit.cover, image: NetworkImage(renderUrl ?? ''))),
      ),
    );

    var placeholder = Container(
      width: 100.0,
      height: 100.0,
      decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.black54,
                Colors.black,
                Color.fromARGB(255, 84, 110, 122)
              ])),
      alignment: Alignment.center,
      child: const Text(
        'FF',
        textAlign: TextAlign.center,
      ),
    );

    var crossFade = AnimatedCrossFade(
      firstChild: placeholder,
      secondChild: finalfantasyAvatar,
      // ignore: unnecessary_null_comparison
      crossFadeState: renderUrl == null
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,
      duration: const Duration(milliseconds: 1000),
    );

    return crossFade;
  }

  void renderFFPic() async {
    await finalfantasy.getImageUrl();
    if (mounted) {
      setState(() {
        renderUrl = finalfantasy.imageUrl;
      });
    }
  }

  Widget get finalfantasyCard {
    return Positioned(
      right: 0.0,
      child: SizedBox(
        width: 290,
        height: 115,
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          color: const Color(0xFFF8F8F8),
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8, left: 64),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Text(
                  widget.finalfantasy.name,
                  style:
                      const TextStyle(color: Color(0xFF000600), fontSize: 27.0),
                ),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star, color: Color(0xFF000600)),
                    Text(': ${widget.finalfantasy.rating}/10',
                        style: const TextStyle(
                            color: Color(0xFF000600), fontSize: 14.0)),
                    const Spacer(),
          TextButton.icon(
            onPressed: showBossesPage,
            icon: const Icon(Icons.shield_outlined, size: 18, color: Color(0xFF000600),),
            label: const Text(': Bosses',
                  style: TextStyle(
                  color: Color(0xFF000600), fontSize: 14.0)),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> showFinalFantasyDetailPage() async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) {
      return FinalFantasyDetailPage(finalfantasy);
    }));
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showFinalFantasyDetailPage(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: SizedBox(
          height: 115.0,
          child: Stack(
            children: <Widget>[
              finalfantasyCard,
              Positioned(top: 7.5, child: finalfantasyImage),
            ],
          ),
        ),
      ),
    );
  }

  void showBossesPage() {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
      return FinalFantasyBossesPage(finalfantasy);
    }));
  }
}
