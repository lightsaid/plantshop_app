import 'package:flutter/material.dart';
import 'package:plantshop_app/podcast_app/podcast_model.dart';
import 'package:plantshop_app/podcast_app/postcast_api.dart';

class PodcastItem extends StatefulWidget {
  final PodcastModel podcast;
  const PodcastItem({super.key, required this.podcast});

  @override
  State<PodcastItem> createState() => _PodcastItemState();
}

class _PodcastItemState extends State<PodcastItem> {
  final podcastApi = PodcastApi();
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.podcast.title),
      trailing: IconButton(
        onPressed: () async {
          final filename = '${widget.podcast.title}/${widget.podcast.id}.mp3';
          podcastApi.downloadAudio(
            widget.podcast.audio,
            filename,
            onReceiveProgress: (count, total) {
              debugPrint("$count / $total = ${count / total}");
            },
          );
        },
        icon: const Icon(Icons.download),
      ),
      leading: Image.asset(
        // 外网的连接加载不出来，就用本地的
        'assets/postcast/bose.jpg',
        height: 100,
        width: 100,
        fit: BoxFit.cover,
      ),
    );
  }
}
