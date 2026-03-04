import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:w7_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_homework/data/repositories/user_history/user_history_repository.dart';
import 'package:w7_homework/ui/screens/home/view_model/home_view_model.dart';
import 'package:w7_homework/ui/screens/home/widget/home_content.dart';
import 'package:w7_homework/ui/states/player_state.dart';
import 'package:w7_homework/ui/states/settings_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SongRepository songRepository = context.read<SongRepository>();
    PlayerState playerState = context.read<PlayerState>();
    AppSettingsState appSettingsState = context.read<AppSettingsState>();
    UserHistoryRepository userHistoryRepository = context
        .read<UserHistoryRepository>();

    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(
        songRepository: songRepository,
        userHistoryRepository: userHistoryRepository,
        playerState: playerState,
        appSettingsState: appSettingsState,
      ),
      child: HomeContent(),
    );
  }
}
