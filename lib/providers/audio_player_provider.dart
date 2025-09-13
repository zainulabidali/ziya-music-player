import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:uuid/uuid.dart';
// import 'package:file_picker/file_picker.dart';
import '../models/song.dart';
import '../models/playlist.dart';

enum RepeatMode { off, one, all }

class AudioPlayerProvider with ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();
  Song? _currentSong;
  List<Song> _allSongs = [];
  List<Playlist> _playlists = [];
  List<Song> _favorites = [];

  bool _isShuffle = false;
  RepeatMode _repeatMode = RepeatMode.off;

  Song? get currentSong => _currentSong;
  List<Song> get allSongs => _allSongs;
  List<Playlist> get playlists => _playlists;
  List<Song> get favorites => _favorites;
  bool get isPlaying => _player.playing;
  bool get isShuffle => _isShuffle;
  RepeatMode get repeatMode => _repeatMode;

  AudioPlayer get player => _player;

  AudioPlayerProvider() {
    _loadDummySongs();
  }

  void _loadDummySongs() {
    _allSongs = [
      Song(
        id: const Uuid().v4(),
        title: "Sample Song 1",
        artist: "Artist A",
        url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
        duration: const Duration(minutes: 5),
      ),
      Song(
        id: const Uuid().v4(),
        title: "Sample Song 2",
        artist: "Artist B",
        url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
        duration: const Duration(minutes: 4),
      ),
    ];
  }

  Future<void> playSong(Song song) async {
    _currentSong = song;
    await _player.setUrl(song.url);
    _player.play();
    notifyListeners();
  }

  void pause() {
    _player.pause();
    notifyListeners();
  }

  void resume() {
    _player.play();
    notifyListeners();
  }

  void toggleFavorite(Song song) {
    song.isFavorite = !song.isFavorite;
    if (song.isFavorite) {
      _favorites.add(song);
    } else {
      _favorites.removeWhere((s) => s.id == song.id);
    }
    notifyListeners();
  }

  void createPlaylist(String name) {
    _playlists.add(Playlist(id: const Uuid().v4(), name: name, songs: []));
    notifyListeners();
  }

  void addToPlaylist(String playlistId, Song song) {
    final playlist = _playlists.firstWhere((p) => p.id == playlistId);
    playlist.songs.add(song);
    notifyListeners();
  }

  // Shuffle & Repeat
  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }

  void toggleRepeat() {
    if (_repeatMode == RepeatMode.off) {
      _repeatMode = RepeatMode.one;
    } else if (_repeatMode == RepeatMode.one) {
      _repeatMode = RepeatMode.all;
    } else {
      _repeatMode = RepeatMode.off;
    }
    notifyListeners();
  }

  void playNext() {
    if (_currentSong == null) return;
    int index = _allSongs.indexOf(_currentSong!);
    if (_isShuffle) {
      index = (index + 1 + (DateTime.now().millisecondsSinceEpoch % _allSongs.length)) % _allSongs.length;
    } else {
      index = (index + 1) % _allSongs.length;
    }
    playSong(_allSongs[index]);
  }

  void playPrevious() {
    if (_currentSong == null) return;
    int index = _allSongs.indexOf(_currentSong!);
    if (_isShuffle) {
      index = (index - 1 + _allSongs.length) % _allSongs.length;
    } else {
      index = (index - 1 + _allSongs.length) % _allSongs.length;
    }
    playSong(_allSongs[index]);
  }

  // Local MP3 picker
  // Future<void> addLocalSong() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.audio);
  //   if (result != null && result.files.isNotEmpty) {
  //     final file = result.files.first;
  //     final song = Song(
  //       id: const Uuid().v4(),
  //       title: file.name,
  //       artist: "Local",
  //       url: file.path!,
  //       duration: const Duration(minutes: 0), // Optional: compute real duration
  //     );
  //     _allSongs.add(song);
  //     notifyListeners();
  //   }
  // }
}
