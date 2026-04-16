// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:music_player/music_player/music_provider.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class MusicsPage extends StatelessWidget {
  MusicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    String formatTime(Duration d) {
      String minutes = d.inMinutes.toString().padLeft(1, '0');
      String seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
      return "$minutes:$seconds";
    }

    final provider = context.watch<MusicProvider>();
    bool stop = provider.isplay;
    return Scaffold(
      backgroundColor: Colors.brown.shade400,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
            //provider.stopMusic();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: Text(
          "${provider.currentActor}",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        backgroundColor: Colors.amber.shade400,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 120),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Card(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                elevation: 12,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.orange),
                  ),
                  child: ClipRRect(
                    child: Image.asset(
                      width: 250,
                      height: 250,
                      fit: BoxFit.fitHeight,
                      "assets/image/image.png",
                    ),
                  ),
                ),
              ),
            ),
            Container(height: 120),
            Text(
              "${provider.currentActor}",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            Text(
              "${provider.currentName}",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5),
            Slider(
              value: provider.sliderValue,
              onChanged: (value) => provider.seekTo(value),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${provider.currentPosition.inMinutes}:${provider.currentPosition.inSeconds}",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "${provider.totalDuration.inMinutes}:${provider.totalDuration.inSeconds}",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_border, color: Colors.white54),
                ),
                GestureDetector(
                  onTap: () => provider.previousMusic(),
                  child: Container(
                    alignment: Alignment.center,
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
                  ),
                ),
                GestureDetector(
                  onTap: () => stop == true
                      ? provider.pauseMusic()
                      : provider.ContMusic(),
                  child: Container(
                    alignment: Alignment.center,
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: stop == true
                        ? Icon(Icons.pause)
                        : Icon(Icons.play_arrow),
                  ),
                ),
                GestureDetector(
                  onTap: () => provider.nextMusic(),
                  child: Container(
                    alignment: Alignment.center,
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Icon(Icons.arrow_forward_ios),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_horiz, color: Colors.white54),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}