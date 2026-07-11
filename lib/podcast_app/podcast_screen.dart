import 'package:flutter/material.dart';
import 'package:plantshop_app/podcast_app/podcast_item.dart';
import 'package:plantshop_app/podcast_app/podcast_model.dart';
import 'package:plantshop_app/podcast_app/postcast_api.dart';

class PodcastScreen extends StatefulWidget {
  const PodcastScreen({super.key});

  @override
  State<PodcastScreen> createState() => _State();
}

class _State extends State<PodcastScreen> {
  List<PodcastModel> podcasts = [];
  final podcastApi = PodcastApi();
  bool loading = false;
  Future<void> fetchPodcasts() async {
    setState(() {
      loading = true;
    });
    final list = await podcastApi.fetchPodcasts();
    setState(() {
      podcasts = list;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchPodcasts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Podcasts'),
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : podcasts.isEmpty
              ? const Center(
                  child: Text('暂无数据'),
                )
              : ListView.separated(
                  itemBuilder: (context, index) {
                    return PodcastItem(podcast: podcasts[index]);
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: podcasts.length,
                ),
    );
  }
}
