import 'package:flutter/material.dart';
import 'package:task11_playlist/features/widgets/gradient_icon.dart';

class TrackCard extends StatelessWidget {
  const TrackCard({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset("assets/images/playlist/amr_khaled02.jpg"),
      ),
      title: Text(
        'Track Title ${index + 1}',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        'Amr Khaled',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: GradientIcon(icon: Icons.favorite, size: 30),
    );
  }
}
