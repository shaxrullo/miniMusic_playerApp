import 'package:flutter/material.dart';
import 'package:music_player/music_player/music_provider.dart';
import 'package:music_player/music_player/musics_page.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MusicProvider>();
    int indexa = provider.currentindex;
    List<String> musicvalue = provider.musicvalue;
    List<String> musickeys = provider.musickeys;
    bool stop = provider.isplay;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          "Music player",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            color: Colors.black,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 12,
            child: Card(
              elevation: 12,
              child: ReorderableListView(
                physics: BouncingScrollPhysics(),
                buildDefaultDragHandles: false,
                children: List.generate(musickeys.length, (indexa) {
                  final item = musicvalue[indexa];
                  return Row(
                    key: ValueKey(musickeys[indexa]),
                    children: [
                      Expanded(
                        flex: 2,
                        child: Image.asset("assets/image/image.png"),
                      ),
                      Expanded(
                        flex: 8,
                        child: GestureDetector(
                          key: Key(musickeys[indexa]),
                          onTap: () {
                            provider.ContMusic();
                            provider.stopMusic();
                            provider.playMusic();
                            context.read<MusicProvider>().selectMusic1(
                              indexa,
                              name: musicvalue[indexa],
                              actor: musickeys[indexa],
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MusicsPage(),
                              ),
                            );
                          },
                          child: Dismissible(
                            key: Key(item),
                            confirmDismiss: (direction) async {
                              return await showDialog(
                                context: context,
                                builder: (ctx) {
                                  return AlertDialog(
                                    title: Text(
                                      "Haqiqatdan o'chirmoqchimisiz?",
                                    ),
                                    content: Text(
                                      "O'chirmoqchi bo'lganingizni\n tasdiqlang!",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(ctx).pop(false);
                                          print(musickeys.length);
                                        },
                                        child: Text("Yo'q"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          setState(() {});
                                          Navigator.of(ctx).pop(true);
                                          musickeys.removeAt(indexa);
                                          musicvalue.removeAt(indexa);
                                          print(musickeys.length);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red[300],
                                        ),
                                        child: Text(
                                          "Ha",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${musicvalue[indexa]}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 24,
                                  ),
                                ),
                                Text(
                                  "${musickeys[indexa]}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      ReorderableDragStartListener(
                        index: indexa,
                        child: Padding(
                          key: Key(item),
                          padding: const EdgeInsets.only(right: 12),
                          child: Icon(Icons.drag_handle, color: Colors.black54),
                        ),
                      ),
                    ],
                  );
                }),

                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) {
                      newIndex--;
                    }
                    final item = musickeys.removeAt(oldIndex);
                    final item1 = musicvalue.removeAt(oldIndex);
                    musickeys.insert(newIndex, item);
                    musicvalue.insert(newIndex, item1);
                  });
                },
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(flex: 2, child: Image.asset("assets/image/image.png")),
                Expanded(
                  flex: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          provider.currentActor! == null
                              ? Text("${provider.currentActor}")
                              : Text("${musickeys[indexa]}"),
                          provider.currentName ! == null
                              ? Text("${provider.currentName}")
                              : Text("${musicvalue[indexa]}"),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 18.0),
                        child: IconButton(
                          onPressed: () => stop == true
                              ? provider.pauseMusic()
                              : provider.ContMusic(),
                          icon: stop == true
                              ? Icon(Icons.pause)
                              : Icon(Icons.play_arrow),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
