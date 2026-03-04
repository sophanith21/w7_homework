import 'package:flutter/material.dart';
import 'package:w7_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_homework/model/settings/app_settings.dart';
import 'package:w7_homework/model/songs/song.dart';
import 'package:w7_homework/ui/states/player_state.dart';
import 'package:w7_homework/ui/states/settings_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final PlayerState _playerState;
  final AppSettingsState _appSettingsState;
  late List<Song> _songs;

  LibraryViewModel({
    required SongRepository songRepository,
    required PlayerState playerState,
    required AppSettingsState appSettingsState,
  }) : _songRepository = songRepository,
       _playerState = playerState,
       _appSettingsState = appSettingsState {
    init();
  }

  void init() {
    _songs = _songRepository.fetchSongs();
  }

  List<Song> get songs => _songs;

  Song? get currentSong => _playerState.currentSong;

  ThemeColor get themeColor => _appSettingsState.theme;

  void playerStart(Song song) {
    _playerState.start(song);
    notifyListeners();
  }

  void playerStop() {
    _playerState.stop();
    notifyListeners();
  }
}
