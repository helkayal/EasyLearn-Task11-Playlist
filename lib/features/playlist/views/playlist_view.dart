import 'package:flutter/material.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';
import 'package:task11_playlist/core/utils/app_string.dart';
import 'package:task11_playlist/features/playlist/model/traack_dm.dart';
import 'package:task11_playlist/features/playlist/widgets/track_card.dart';

class PlaylistView extends StatelessWidget {
  final ValueChanged<int>? onTrackSelected;
  final int selectedIndex;

  const PlaylistView({
    super.key,
    required this.onTrackSelected,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      decoration: const BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Column(
          spacing: 30,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.playlist,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: ListView.separated(
                  key: const PageStorageKey('playlistScroll'),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () => onTrackSelected?.call(index),
                      child: TrackCard(
                        index: index,
                        selectedIndex: selectedIndex,
                      ),
                    );
                  },
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemCount: playlist.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
