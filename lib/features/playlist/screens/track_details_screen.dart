import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';
import 'package:task11_playlist/features/playlist/model/traack_dm.dart';
import 'package:task11_playlist/features/widgets/custom_icon.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class TrackDetailsScreen extends StatefulWidget {
  final AudioPlayer player;
  final int selectedIndex;
  final void Function(int) onIndexChanged;

  const TrackDetailsScreen({
    super.key,
    required this.player,
    required this.selectedIndex,
    required this.onIndexChanged,
  });

  @override
  State<TrackDetailsScreen> createState() => _TrackDetailsScreenState();
}

class _TrackDetailsScreenState extends State<TrackDetailsScreen> {
  bool isPlaying = false;
  bool isShuffle = false;
  bool isRepeat = false;

  late int index;

  Duration current = Duration.zero;
  Duration total = Duration.zero;

  late StreamSubscription positionSub;
  late StreamSubscription durationSub;
  late StreamSubscription stateSub;

  @override
  void initState() {
    super.initState();

    index = widget.selectedIndex;

    positionSub = widget.player.positionStream.listen((pos) {
      if (!mounted) return;
      setState(() => current = pos);
    });

    durationSub = widget.player.durationStream.listen((dur) {
      if (!mounted) return;
      setState(() => total = dur ?? Duration.zero);
    });

    stateSub = widget.player.playerStateStream.listen((state) {
      if (!mounted) return;

      if (state.processingState == ProcessingState.completed) {
        widget.player.pause();
        widget.player.seek(Duration.zero);

        setState(() {
          current = Duration.zero;
          isPlaying = false;
        });
      } else {
        setState(() {
          isPlaying = widget.player.playing;
        });
      }
    });
  }

  String formatTime(Duration d) {
    return "${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}";
  }

  Future<void> playTrack(int newIndex) async {
    index = newIndex;

    widget.onIndexChanged(index);

    await widget.player.setAsset(playlist[index].audio);
    await widget.player.play();
  }

  Future<void> playNext() async {
    if (isShuffle) {
      final randomIndex =
          (playlist.length *
                  (DateTime.now().millisecondsSinceEpoch % 1000) /
                  1000)
              .floor();
      await playTrack(randomIndex);
      setState(() {});
      return;
    }

    if (index < playlist.length - 1) {
      await playTrack(index + 1);
      setState(() {});
    } else if (isRepeat) {
      await playTrack(0);
      setState(() {});
    }
  }

  Future<void> playPrevious() async {
    if (current.inSeconds > 3) {
      await widget.player.seek(Duration.zero);
      return;
    }

    if (index > 0) {
      await playTrack(index - 1);
      setState(() {});
    } else if (isRepeat) {
      await playTrack(playlist.length - 1);
      setState(() {});
    }
  }

  Future<void> toggleRepeat() async {
    setState(() => isRepeat = !isRepeat);
  }

  Future<void> toggleShuffle() async {
    setState(() => isShuffle = !isShuffle);
  }

  @override
  void dispose() {
    positionSub.cancel();
    durationSub.cancel();
    stateSub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final track = playlist[index];
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.whiteColor,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Spacer(),
                  const Icon(
                    Icons.circle,
                    color: AppColors.purpleColor,
                    size: 12,
                  ),
                  SizedBox(width: 2),
                  const Icon(
                    Icons.circle,
                    color: AppColors.whiteColor,
                    size: 10,
                  ),
                  Spacer(),
                  const Icon(Icons.more_vert, color: AppColors.whiteColor),
                ],
              ),

              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppColors.blueColor, AppColors.purpleColor],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.purpleColor.withValues(alpha: .8),
                      blurRadius: 80,
                      spreadRadius: 30,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: size.width * 0.32,
                  backgroundImage: AssetImage(track.image),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          track.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      const Icon(
                        Icons.share,
                        color: AppColors.whiteColor,
                        size: 28,
                      ),
                      const SizedBox(width: 15),
                      const GradientIcon(icon: Icons.favorite, size: 30),
                    ],
                  ),
                  Text(
                    track.artist,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),

              Column(
                children: [
                  Slider(
                    value: current.inSeconds
                        .clamp(0, total.inSeconds)
                        .toDouble(),
                    min: 0,
                    max: total.inSeconds == 0 ? 1 : total.inSeconds.toDouble(),
                    onChanged: (value) =>
                        widget.player.seek(Duration(seconds: value.toInt())),
                    activeColor: AppColors.blueColor,
                    inactiveColor: AppColors.purpleColor.withValues(alpha: .5),
                    thumbColor: AppColors.whiteColor.withValues(alpha: .5),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatTime(current),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        formatTime(total),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: toggleShuffle,
                    child: Icon(
                      Icons.shuffle_outlined,
                      color: isShuffle
                          ? AppColors.blueColor
                          : AppColors.whiteColor.withValues(alpha: .6),
                      size: 28,
                    ),
                  ),

                  GestureDetector(
                    onTap: playPrevious,
                    child: Icon(
                      Icons.skip_previous_outlined,
                      color: AppColors.whiteColor.withValues(alpha: .6),
                      size: 40,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      isPlaying ? widget.player.pause() : widget.player.play();
                    },
                    child: CustomIcon(
                      icon: isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 60,
                    ),
                  ),

                  GestureDetector(
                    onTap: playNext,
                    child: Icon(
                      Icons.skip_next_outlined,
                      color: AppColors.whiteColor.withValues(alpha: .6),
                      size: 40,
                    ),
                  ),

                  GestureDetector(
                    onTap: toggleRepeat,
                    child: Icon(
                      Icons.repeat_one_outlined,
                      color: isRepeat
                          ? AppColors.blueColor
                          : AppColors.whiteColor.withValues(alpha: .6),
                      size: 28,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
