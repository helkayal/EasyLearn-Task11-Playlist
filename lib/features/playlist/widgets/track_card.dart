import 'package:flutter/material.dart';
import 'package:task11_playlist/features/playlist/model/traack_dm.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class TrackCard extends StatelessWidget {
  final int index;
  final int selectedIndex;

  const TrackCard({
    super.key,
    required this.index,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          playlist[index].image,
          height: 50,
          width: 50,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        playlist[index].title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        playlist[index].artist,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: GradientIcon(
        icon: selectedIndex == index
            ? Icons.multitrack_audio_sharp
            : Icons.favorite,
        size: 30,
      ),
    );
  }
}
