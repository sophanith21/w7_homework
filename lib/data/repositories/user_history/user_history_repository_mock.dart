import 'package:w7_homework/data/repositories/user_history/user_history_repository.dart';

class UserHistoryRepositoryMock implements UserHistoryRepository {
  final List<String> _songHistories = [];

  @override
  void addSongHistory(String songId) {
    _songHistories.remove(songId);
    _songHistories.add(songId);
  }

  @override
  List<String> get histories => [..._songHistories];
}
