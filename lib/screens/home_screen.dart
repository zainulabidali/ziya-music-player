import 'package:flutter/material.dart';
import 'package:music_player/screens/favorites_screen.dart';
import 'package:music_player/screens/playlists_screen.dart';
import 'package:provider/provider.dart';
import '../providers/audio_player_provider.dart';
import 'now_playing_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final audioProvider = Provider.of<AudioPlayerProvider>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 176, 192, 59), Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Text(
              "Music Player",
              style: TextStyle(
                fontSize: 35,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Top quick access buttons (Favorites / Playlists)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickButton(
                    context,
                    Icons.favorite,
                    "Favorites",
                    Colors.redAccent,
                    const FavoritesScreen(),
                  ),
                  _buildQuickButton(
                    context,
                    Icons.playlist_play,
                    "Playlists",
                    Colors.orangeAccent,
                    const PlaylistsScreen(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Songs List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: audioProvider.allSongs.length,
                itemBuilder: (ctx, i) {
                  final song = audioProvider.allSongs[i];
                  return GestureDetector(
                    onTap: () {
                      audioProvider.playSong(song);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NowPlayingScreen(),
                        ),
                      );
                    },
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NowPlayingScreen(),
                          ),
                        );
                      },

                      child: Card(
                        color: const Color.fromARGB(53, 167, 174, 105),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.orangeAccent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.music_note,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          title: Text(
                            song.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            song.artist,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.play_circle_outline,
                              color: Colors.orangeAccent,
                              size: 45,
                            ),
                            onPressed: () {
                              audioProvider.playSong(song);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const NowPlayingScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => audioProvider.addLocalSong(),
      //   backgroundColor: Colors.orangeAccent,
      //   child: const Icon(Icons.library_music, color: Colors.white),
      // ),
    );
  }

  // Updated _buildQuickButton
  Widget _buildQuickButton(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    Widget navigateTo,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => navigateTo));
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
