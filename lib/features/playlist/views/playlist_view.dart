import 'package:flutter/material.dart';
import 'package:task11_playlist/core/theme/app_colors.dart';
import 'package:task11_playlist/core/utils/app_string.dart';
import 'package:task11_playlist/features/playlist/widgets/track_card.dart';

class PlaylistView extends StatelessWidget {
  const PlaylistView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: const BorderRadius.only(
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
                  itemBuilder: (context, index) {
                    return TrackCard(index: index);
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 10);
                  },
                  itemCount: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
