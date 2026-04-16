import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class MusicProvider extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();

  Duration currentPosition = Duration.zero;
  Duration totalDuration = Duration.zero;

  double get sliderValue {
    if (totalDuration.inSeconds == 0) return 0.0;
    return currentPosition.inSeconds / totalDuration.inSeconds;
  }

  List<String> music = [
    "music/aggu31 - youtube video #LMzAssOr2zE.mp3",
    "music/cDb9Vkkpx0E.mp3",
    "music/Frank Sinatra - The world we knew (over and over).mp3",
    "music/Gorillaz - Feel Good Inc. (Official Video).mp3",
    "music/iQu1kpQ9Oyo.mp3",
    "music/KtlgYxa6BMU.mp3",
    "music/Let_It_Be_Music_Travel_Love_Friends_Al_Wathba_Fossil_Dunes.mp3",
    "music/MFaADBTk0Ik.mp3",
    "music/Namiq Qasimov - Sene Baxim 2025 (Official Music Video).mp3",
    "music/NUOR GARSAS - ozon (DIEEZ REMIX).mp3",
    "music/Ozod Shukrulloyev - Ozod Shukrulloyev -Qum Qasr (2025).mp3",
    "music/Sasha Komovich - Расскажи, Снегурочка.mp3",
  ];

  Map<String, String> music1 = {
    "Janob Rasul": "Kabutlar",
    "Ozoda Nursaidova": "Jiguli",
    "David Kushner": "Daylight",
    "Konsta": "Yolg'iz",
    "Shahzoda": "Keraging Yo'q",
    "Shoxrux": "Aybsiz",
    "Munisa Rizayeva": "Armon",
    "Ulug'bek Rahmatullayev": "Yana Yana",
    "Yulduz Usmonova": "Dunyo",
    "Jah Khalib": "Medina",
    "Miyagi": "Captain",
    "Eminem": "Lose Yourself",
  };

  late List<String> musicvalue = music1.values.toList();
  late List<String> musickeys = music1.keys.toList();

  int _currentindex = 0;
  bool _isplay = false;

  String _currentName = "";
  String _currentActor = "";

  String get currentName => _currentName;
  String get currentActor => _currentActor;

  int get currentindex => _currentindex;
  bool get isplay => _isplay;
  String get currentMusic => music[_currentindex];

  MusicProvider() {
    // Faqat listener shu yerda
    _player.onPlayerComplete.listen((event) {
      nextMusic(); 
    });
    initplayer();
  }

  void selectMusic1(int index, {required String name, required String actor}) {
    _currentindex = index;
    _currentName = name; // ✅ nom saqlanadi
    _currentActor = actor; // ✅ actor saqlanadi
    playMusic();
    notifyListeners();
  }

  void playMusic() async {
    await _player.play(AssetSource(music[_currentindex]));
    _isplay = true;
    notifyListeners();
  }

  void stopMusic() async {
    await _player.stop();
    _isplay = false;
    notifyListeners();
  }

  void pauseMusic() async {
    await _player.pause();
    _isplay = false;
    notifyListeners();
  }

  void ContMusic() async {
    await _player.resume();
    _isplay = true;
    notifyListeners();
  }

  void nextMusic() {
    if (_currentindex < music.length - 1) {
      // ✅ <= emas, < ishlatish kerak
      _currentindex++;
    } else {
      _currentindex = 0;
    }
    _currentName = musicvalue[_currentindex];
    _currentActor = musickeys[_currentindex];
    playMusic();
    notifyListeners();
  }

  void initplayer() {
    _player.onPositionChanged.listen((position) {
      currentPosition = position;
      notifyListeners();
    });

    _player.onDurationChanged.listen((changed) {
      totalDuration = changed;
      notifyListeners();
    });
  }

  void seekTo(double value) {
    final newPosition = Duration(
      seconds: (value * totalDuration.inSeconds).toInt(),
    );
    _player.seek(newPosition);
  }

  void previousMusic() {
    if (_currentindex > 0) {
      _currentindex--;
    } else {
      _currentindex = music.length - 1;
    }
    _currentName = musicvalue[_currentindex];
    _currentActor = musickeys[_currentindex];
    playMusic();
    notifyListeners();
  }

  void selectMusic(int index) {
    _currentindex = index;
    playMusic(); // ✅ Endi ko'radi!
    notifyListeners();
  }

  void reorderMusic(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final item = music.removeAt(oldIndex);
    music.insert(newIndex, item);
    notifyListeners();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
