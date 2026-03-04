import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w7_homework/ui/screens/home/view_model/home_view_model.dart';
import 'package:w7_homework/ui/screens/library/widgets/library_content.dart';
import 'package:w7_homework/ui/theme/theme.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    HomeViewModel homeViewModel = context.watch<HomeViewModel>();

    return Container(
      color: homeViewModel.themeColor.backgroundColor,
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 16),
          Text(
            "Home",
            textAlign: TextAlign.center,
            style: AppTextStyles.heading,
          ),

          SizedBox(height: 50),
          Text(
            "Your recent songs",
            style: AppTextStyles.label.copyWith(color: AppColors.neutralLight),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: homeViewModel.recentSongs.length,
              itemBuilder: (context, index) => SongTile(
                song: homeViewModel.recentSongs[index],
                isPlaying:
                    homeViewModel.currentSong ==
                    homeViewModel.recentSongs[index],
                onTap: () {
                  homeViewModel.playerStart(homeViewModel.recentSongs[index]);
                },
              ),
            ),
          ),

          SizedBox(height: 50),

          Text(
            "You might also like",
            style: AppTextStyles.label.copyWith(color: AppColors.neutralLight),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: homeViewModel.suggestedSongs.length,
              itemBuilder: (context, index) => SongTile(
                song: homeViewModel.suggestedSongs[index],
                isPlaying:
                    homeViewModel.currentSong ==
                    homeViewModel.suggestedSongs[index],
                onTap: () {
                  homeViewModel.playerStart(
                    homeViewModel.suggestedSongs[index],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
