import 'package:flutter/material.dart';
import 'package:flutter_application_2/src/menu/drawer_menu.dart';

class ImageScale extends StatelessWidget {
  const ImageScale({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App")),
      drawer: DrawerMenu(),
      body: const SafeArea(child: ImageViewer()),
    );
  }
}

class ImageViewer extends StatefulWidget {
  const ImageViewer({super.key});
  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

String url = '';
String filePath = '';
final imageUrlController = TextEditingController();
String menuValue = 'Internet';
bool pickerActive = false;

class _ImageViewerState extends State<ImageViewer> {
  final TextEditingController imageUrlController = TextEditingController();
  String? url;

  @override
  void dispose() {
    imageUrlController.dispose();
    super.dispose();
  }

  void setImageUrl() {
    final text = imageUrlController.text.trim();
    if (mounted && text.isNotEmpty) {
      setState(() {
        url = text;
      });
    }
  }

  void clearImageURL() {
    if (mounted) {
      setState(() {
        url = null;
      });
      imageUrlController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Paste an image URL',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          TextField(
            controller: imageUrlController,
            decoration: const InputDecoration(
              hintText: 'https://example.com/image.jpg',
              prefixIcon: Icon(Icons.link),
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => setImageUrl(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton(onPressed: setImageUrl, child: const Text('Load image')),
              const SizedBox(width: 12),
              OutlinedButton(onPressed: clearImageURL, child: const Text('Clear')),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: (url == null || url!.isEmpty)
                  ? const Center(child: Text('No image loaded'))
                  : InteractiveViewer(
                      minScale: 0.2,
                      maxScale: 4.0,
                      child: Image.network(
                        url!,
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          final expected = progress.expectedTotalBytes;
                          final loaded = progress.cumulativeBytesLoaded;
                          return Center(
                            child: CircularProgressIndicator(
                              value: expected != null ? loaded / expected : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stack) => const Center(
                          child: Text('Failed to load image'),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
