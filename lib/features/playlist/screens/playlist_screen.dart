import 'package:flutter/material.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';
import 'package:task11_playlist/features/playlist/views/playlist_view.dart';
import 'package:task11_playlist/features/widgets/custom_icon.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  late String playlistCover;

  @override
  void initState() {
    super.initState();
    playlistCover = 'assets/images/playlist_cover.png';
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
                playlistCover,
                width: size.width,
                fit: BoxFit.contain,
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
              Positioned(
                top: MediaQuery.of(context).size.height * 0.25,
                left: 0,
                right: 0,
                bottom: 0,
                child: PlaylistView(),
              ),
              Positioned(
                top: size.height * 0.25 - 20,
                right: 20,
                child: CustomIcon(icon: Icons.pause, size: 40),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
