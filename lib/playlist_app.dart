import 'package:flutter/material.dart';
import 'package:task11_playlist/core/theme/app_theme.dart';
import 'package:task11_playlist/features/playlist/screens/playlist_screen.dart';

class PlaylistApp extends StatelessWidget {
  const PlaylistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      home: PlaylistScreen(),
    );
  }
}
