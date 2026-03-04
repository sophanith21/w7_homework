abstract class UserHistoryRepository {
  void addSongHistory(String songId);

  List<String> get histories;
}
