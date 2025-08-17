import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/src/menu/audio_buttons.dart';
import 'package:flutter_application_2/src/menu/drawer_menu.dart';

import 'package:just_audio/just_audio.dart';
import 'package:mime/mime.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_2/src/menu/audio_slider.dart';
import 'package:rxdart/rxdart.dart';

class AudioPlayback extends StatefulWidget {
  const AudioPlayback({super.key});

  @override
  State<AudioPlayback> createState() => _AudioPlaybackState();
}

class _AudioPlaybackState extends State<AudioPlayback> with WidgetsBindingObserver{
  final player = AudioPlayer();
  String filePath = '';
  bool pickerActive = false;

  @override
  void initState() {
    super.initState();
        ambiguate(WidgetsBinding.instance)!.addObserver(this);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
    ));
  }

  @override
  void dispose() {
        ambiguate(WidgetsBinding.instance)!.removeObserver(this);
    player.dispose();
//     super.dispose();
    super.dispose();
  }
    
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      player.stop();
    }
  }

  // Removed URL-based playback; only local file selection is supported

  void setAudioPath() async {
    pickerActive = true;
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null && mounted && isAudio(result.files.single.path!)) {
      setState(()  {
        filePath = result.files.single.path!;
      });
      await initPath();
    } else {}
    pickerActive = false;
  }

      Future<void> initPath() async {        final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    try {
      await player.setAudioSource(AudioSource.file(filePath));
    } on PlayerException catch (e) {
      print("Error loading audio source: $e");
    }
    }

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
          player.positionStream,
          player.bufferedPositionStream,
          player.durationStream,
          (position, bufferedPosition, duration) => PositionData(
              position, bufferedPosition, duration ?? Duration.zero));

  void clearAudioURL() {
  // Deprecated: Internet option removed
  }

  void clearAudioPath() {
    if (mounted) {
      setState(() {
        filePath = '';
      });
  player.stop();
    }
  }

  bool isAudio(path) {
    List<int> header = File(path).readAsBytesSync().toList().sublist(0, 4);
    return lookupMimeType(path, headerBytes: header)!.contains('audio');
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
                'Choose an audio file',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: !pickerActive ? setAudioPath : null,
                    child: const Text('Select audio'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: filePath.isNotEmpty ? clearAudioPath : null,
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
                  child: filePath.isEmpty
                      ? const Center(child: Text('No audio selected'))
                      : Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ControlButtons(player),
                              const SizedBox(height: 8),
                              StreamBuilder<PositionData>(
                                stream: _positionDataStream,
                                builder: (context, snapshot) {
                                  final positionData = snapshot.data;
                                  return SeekBar(
                                    duration:
                                        positionData?.duration ?? Duration.zero,
                                    position:
                                        positionData?.position ?? Duration.zero,
                                    bufferedPosition: positionData
                                            ?.bufferedPosition ??
                                        Duration.zero,
                                    onChangeEnd: player.seek,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} //https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3
