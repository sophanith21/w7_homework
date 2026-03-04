import 'package:flutter/widgets.dart';
import 'package:w7_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_homework/data/repositories/user_history/user_history_repository.dart';
import 'package:w7_homework/model/settings/app_settings.dart';
import 'package:w7_homework/model/songs/song.dart';
import 'package:w7_homework/ui/states/player_state.dart';
import 'package:w7_homework/ui/states/settings_state.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final UserHistoryRepository _userHistoryRepository;
  final PlayerState _playerState;
  final AppSettingsState _appSettingsState;
  late List<Song> _song;

  HomeViewModel({
    required SongRepository songRepository,
    required UserHistoryRepository userHistoryRepository,
    required PlayerState playerState,
    required AppSettingsState appSettingsState,
  }) : _playerState = playerState,
       _appSettingsState = appSettingsState,
       _userHistoryRepository = userHistoryRepository,
       _songRepository = songRepository {
    init();
  }

  void init() {
    _song = _songRepository.fetchSongs();
  }

  Song? get currentSong => _playerState.currentSong;

  ThemeColor get themeColor => _appSettingsState.theme;

  List<Song> get recentSongs {
    return _userHistoryRepository.histories.reversed
        .map((id) => _songRepository.fetchSongById(id))
        .whereType<Song>()
        .toList();
  }

  List<Song> get suggestedSongs {
    return _song
        .where((e) => !_userHistoryRepository.histories.contains(e.id))
        .toList();
  }

  void playerStart(Song song) {
    _playerState.start(song);
    _userHistoryRepository.addSongHistory(song.id);
    notifyListeners();
  }

  void playerStop() {
    _playerState.stop();
    notifyListeners();
  }
}
