import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/song_model.dart';
import '../../provider/media_provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final songs = SongModel.getSampleSongs();

  @override
  Widget build(BuildContext context) {
    final mediaProvider = Provider.of<MediaProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Music Player")),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];

          return ListTile(
            title: Text(song.title),
            subtitle: Text(song.artist),
            trailing: IconButton(
              icon: const Icon(Icons.play_arrow),
              onPressed: () {
                mediaProvider.playSong(song);
              },
            ),
          );
        },
      ),
    );
  }
}