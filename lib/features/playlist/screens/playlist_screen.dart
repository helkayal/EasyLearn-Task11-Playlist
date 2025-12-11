import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';
import 'package:task11_playlist/features/playlist/screens/track_details_screen.dart';
import 'package:task11_playlist/features/playlist/views/playlist_view.dart';
import 'package:task11_playlist/features/playlist/model/traack_dm.dart';
import 'package:task11_playlist/features/widgets/custom_icon.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  int selectedIndex = -1;
  final player = AudioPlayer();
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();

    player.playerStateStream.listen((state) {
      setState(() {
        isPlaying = state.playing;
      });
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> playTrack(int index) async {
    if (selectedIndex == index) {
      await togglePlayPause();
      return;
    }

    setState(() => selectedIndex = index);

    await player.setAsset(playlist[index].audio);
    await player.play();

    setState(() => isPlaying = true);
  }

  Future<void> togglePlayPause() async {
    if (selectedIndex == -1) return;

    if (player.playing) {
      await player.pause();
      setState(() => isPlaying = false);
    } else {
      await player.play();
      setState(() => isPlaying = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: size.height,
          child: Stack(
            children: [
              Image.asset(
                selectedIndex == -1
                    ? 'assets/images/playlist_cover.png'
                    : playlist[selectedIndex].image,
                height: size.height * .25,
                width: size.width,
                fit: BoxFit.fill,
              ),

              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.whiteColor,
                      size: 20,
                    ),
                    GradientIcon(icon: Icons.favorite, size: 30),
                  ],
                ),
              ),

              if (selectedIndex != -1)
                Positioned(
                  top: size.height * 0.25 - 65,
                  left: 5,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TrackDetailsScreen(
                            player: player,
                            selectedIndex: selectedIndex,
                            onIndexChanged: (newIndex) {
                              setState(() {
                                selectedIndex = newIndex;
                              });
                            },
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blackColor.withValues(alpha: .6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            playlist[selectedIndex].title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            playlist[selectedIndex].artist,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              Positioned(
                top: size.height * 0.25,
                left: 0,
                right: 0,
                bottom: 0,
                child: PlaylistView(
                  selectedIndex: selectedIndex,
                  onTrackSelected: playTrack,
                ),
              ),

              Positioned(
                top: size.height * 0.25 - 20,
                right: 25,
                child: InkWell(
                  onTap: togglePlayPause,
                  child: CustomIcon(
                    icon: isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
