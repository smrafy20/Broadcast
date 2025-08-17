import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/src/menu/drawer_menu.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';

import 'package:mime/mime.dart';
import 'package:chewie/chewie.dart';

class VideoPlayerApp extends StatelessWidget {
  const VideoPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
  return const VideoPlayerScreen();
  }
}

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? controller;
  ChewieController? chewieController;
  late Chewie playerWidget;
  String filePath = '';
  bool pickerActive = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    chewieController?.dispose();
    super.dispose();
  }

  // Removed URL-based playback; only local file selection is supported

  void setVideoPath() async {
    pickerActive = true;
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null && mounted && isVideo(result.files.single.path!)) {
      setState(() {
        filePath = result.files.single.path!;
      });
      controller = VideoPlayerController.file(
        File(filePath),
        videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: false),
      );
      chewieController = ChewieController(
        videoPlayerController: controller!,
        autoPlay: true,
        looping: true,
        showControls: true,
      );
    } else {}
        pickerActive = false;

  }

  // Internet option removed

  void clearVideoPath() {
    if (mounted) {
      setState(() {
        filePath = '';
      });
    }
  }

  bool isVideo(path) {
    List<int> header = File(path).readAsBytesSync().toList().sublist(0, 4);
    return lookupMimeType(path, headerBytes: header)!.contains('video');
  }

  // Selection menu removed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App")),
      drawer: DrawerMenu(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Choose a video file',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: !pickerActive ? setVideoPath : null,
                    child: const Text('Select video'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: filePath.isNotEmpty ? clearVideoPath : null,
                    child: const Text('Clear'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: (filePath.isEmpty || chewieController == null)
                      ? const Center(child: Text('No video selected'))
                      : Chewie(controller: chewieController!),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
