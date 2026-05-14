import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_application_11/domain/entities/song.dart';

class MediaProvider extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool isPlaying = false;
  Song? currentSong;

  Future<void> playSong(Song song) async {
    currentSong = song;

    await _audioPlayer.play(UrlSource(song.url));

    isPlaying = true;
    notifyListeners();
  }

  Future<void> pauseSong() async {
    await _audioPlayer.pause();
    isPlaying = false;
    notifyListeners();
  }

  Future<void> stopSong() async {
    await _audioPlayer.stop();
    isPlaying = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
