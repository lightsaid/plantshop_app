import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:plantshop_app/podcast_app/podcast_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PodcastApi {
  final dio = Dio();
  Future<List<PodcastModel>> fetchPodcasts() async {
    // TODO: 更换url
    // const url = "";
    // final headers = {
    //   'Accept': 'application/json',
    // };
    // if (await InternetConnectionChecker.instance.hasConnection) {
    //   final response = await dio.get(
    //     url,
    //     options: Options(headers: headers),
    //   );
    //   final results = response.data['results'] as List;
    //   final podcasts =
    //       results.map((json) => PodcastModel.fromJson(json)).toList();
    //   return podcasts;
    // } else {
    //   return [];
    // }

    // 模拟接口请求
    return Future.delayed(const Duration(seconds: 2), () {
      final results = [
        {
          "id": "92ef6217401b4977bd1572050e1c9cb7",
          "rss": "https://www.spreaker.com/show/2772277/episodes/feed",
          "link":
              "https://www.spreaker.com/episode/star-wars-resistance-season-2-trailer-breakdown--18822065?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/92ef6217401b4977bd1572050e1c9cb7/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/tatooine-sons-a/star-wars-resistance-season-7Etxi6_ZaVp-XoDfGy_McRh.1400x1400.jpg",
          "podcast": {
            "id": "bb07dd67f87f4a03ada449f52f345d08",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/tatooine-sons-a-star-wars-podcast-tatooine-ejkGR4VgHuU-Z4o9zjNxrVG.1400x1400.jpg",
            "genre_ids": [68, 214, 262],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/tatooine-sons-a-star-wars-podcast-tatooine-3OjEByQrqTb-Z4o9zjNxrVG.300x300.jpg",
            "listen_score": 41,
            "title_original": "Tatooine Sons: A Star Wars Podcast",
            "listennotes_url":
                "https://www.listennotes.com/c/bb07dd67f87f4a03ada449f52f345d08/",
            "title_highlighted": "Tatooine Sons: A Star Wars Podcast",
            "publisher_original": "Tatooine Sons",
            "publisher_highlighted": "Tatooine Sons",
            "listen_score_global_rank": "1.5%"
          },
          "itunes_id": 1320519143,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/tatooine-sons-a/star-wars-resistance-season-xQuftaHlwoj-XoDfGy_McRh.300x300.jpg",
          "pub_date_ms": 1565836754284,
          "guid_from_rss": "https://api.spreaker.com/episode/18822065",
          "title_original": "Star Wars: Resistance Season 2 Trailer Breakdown",
          "listennotes_url":
              "https://www.listennotes.com/e/92ef6217401b4977bd1572050e1c9cb7/",
          "audio_length_sec": 1523,
          "explicit_content": false,
          "title_highlighted":
              "<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: Resistance Season 2 Trailer Breakdown",
          "description_original":
              "Star Wars fans were pleasantly surprised - and subsequently SHOCKED - with the release of the Season 2 trailer for Star Wars: Resistance! The shocking part was the announcement that Season 2 will ALSO be the FINAL SEASON of the series.<br /><br />Join Samuel the Hutt, BB-N8, and the Bow Tie Jedi Guy as we break down the trailer, give our speculation, and discuss why we think it's the final season.<br /><br />PLUS! Tatooine Sons: A Star Wars Podcast is excited to announce a NEW PODCAST SERIES called Rehashing the Resistance! Join us each Monday as we break down the latest episode as we follow Kaz, Tora, Yeager, Neeku, and the rest of the crew of The Colossus as they evade capture from the dreaded First Order on their way to connect with Poe Dameron, General Leia, and the rest of the larger Resistance! <br /><br />Check out our website: <a href=\"https://www.tatooinesons.com/\" rel=\"noopener\">https://www.tatooinesons.com/</a><br /><br />Subscribe to our YouTube Channel: <a href=\"https://www.youtube.com/tatooine-sons\" rel=\"noopener\">https://www.youtube.com/tatooine-sons</a><br /><br />Check out our Patreon page: <a href=\"https://www.patreon.com/tatooinesons\" rel=\"noopener\">https://www.patreon.com/tatooinesons</a><br /><br />Follow us on Twitter: <a href=\"https://twitter.com/TatooineSons\" rel=\"noopener\">https://twitter.com/TatooineSons</a><br /><br />Like us on Facebook: <a href=\"https://www.facebook.com/TatooineSons\" rel=\"noopener\">https://www.facebook.com/TatooineSons</a><br /><br />Check out our Instagram: <a href=\"https://www.instagram.com/tatooinesons\" rel=\"noopener\">https://www.instagram.com/tatooinesons</a>",
          "description_highlighted":
              "...<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> fans were pleasantly surprised - and subsequently SHOCKED - with the release of the Season 2 trailer for <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: Resistance!...",
          "transcripts_highlighted": []
        },
        {
          "id": "58259b77bb9442c3a081df75ab6b7dde",
          "rss":
              "https://feeds.acast.com/public/shows/d41a80b2-1fe3-45dc-9966-79caeb36e911",
          "link":
              "https://play.acast.com/s/theweeklyplanet/the-lost-star-wars-sequel-caravan-of-garbage?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/58259b77bb9442c3a081df75ab6b7dde/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/the-weekly-planet/the-lost-star-wars-sequel-QvFE9jXc0b5-DZn5tRiI21y.1400x1400.jpg",
          "podcast": {
            "id": "d71a0c8c86c04badae9d795bcf2bd209",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/the-weekly-planet-planet-broadcasting-UdH2QL4iYT3-wgBxjesa9EW.1400x1400.jpg",
            "genre_ids": [68, 100, 133, 138],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/the-weekly-planet-planet-broadcasting-tzBesijPhcZ-wgBxjesa9EW.300x300.jpg",
            "listen_score": 74,
            "title_original": "The Weekly Planet",
            "listennotes_url":
                "https://www.listennotes.com/c/d71a0c8c86c04badae9d795bcf2bd209/",
            "title_highlighted": "The Weekly Planet",
            "publisher_original": "Planet Broadcasting",
            "publisher_highlighted": "Planet Broadcasting",
            "listen_score_global_rank": "0.01%"
          },
          "itunes_id": 718158767,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/the-weekly-planet/the-lost-star-wars-sequel-6wmuPVdJYgl-DZn5tRiI21y.300x300.jpg",
          "pub_date_ms": 1473913008792,
          "guid_from_rss": "596a4e6f3efba50bc6cbff7e141b8948",
          "title_original": "The Lost Star Wars Sequel - Caravan Of Garbage",
          "listennotes_url":
              "https://www.listennotes.com/e/58259b77bb9442c3a081df75ab6b7dde/",
          "audio_length_sec": 1757,
          "explicit_content": false,
          "title_highlighted":
              "The Lost <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> Sequel - Caravan Of Garbage",
          "description_original":
              "<p>Welcome to the first episode of Caravan of Garbage, the show where we delve into the past to uncover some of the hidden forgotten gems. A comic! A movie! A game! Who knows? Not even us. This week, Star Wars: Splinter Of The Mind's Eye. The follow up to the original Star Wars that nearly was. Probably for the best it wasn't. Thanks for listening!</p><br /><p>Find an animated version of this episode at <a href=\"https://www.youtube.com/mrsundaymovies\" target=\"_blank\">youtube.com/mrsundaymovies</a> this Sunday. It's amazing. Because I didn't make it.</p><br /><p>Amazon affiliate link: <a href=\"https://amzn.to/2nc12P4\" target=\"_blank\">https://amzn.to/2nc12P4</a></p><p>Patreon: <a href=\"https://www.patreon.com/mrsundaymovies\" target=\"_blank\">https://www.patreon.com/mrsundaymovies</a></p><p>Mr Sunday Movies YouTube Channel: <a href=\"https://goo.gl/lB90W2\" target=\"_blank\">https://goo.gl/lB90W2</a></p><p>The Weekly Planet YouTube Channel: <a href=\"https://goo.gl/1ZQFGH\" target=\"_blank\">https://goo.gl/1ZQFGH</a></p><p>Find our T-Shirts here: <a href=\"https://goo.gl/q6gE9C\" target=\"_blank\">https://goo.gl/q6gE9C</a></p><hr /><p style=\"color: grey; font-size: 0.75em;\"> Hosted on Acast. See <a href=\"https://acast.com/privacy\" rel=\"noopener noreferrer\" style=\"color: grey;\" target=\"_blank\">acast.com/privacy</a> for more information.</p>",
          "description_highlighted":
              "... This week, <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: Splinter Of The Mind's Eye. The follow up to the original <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> that nearly was. Probably for the best it wasn't. Thanks for listening!...",
          "transcripts_highlighted": []
        },
        {
          "id": "926af8a84d79490ab2469e2ee9d26be2",
          "rss":
              "https://www.omnycontent.com/d/playlist/98a2599f-cd9b-4f2a-9be4-b22c00e585f2/e124bc8b-ea9b-44ec-a3a0-b36401397203/1dd1971f-f865-4637-843a-b36401397209/podcast.rss",
          "link":
              "https://www.spreaker.com/user/10222905/star-wars-the-rise-of-skywalker-trailer-?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/926af8a84d79490ab2469e2ee9d26be2/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/mac-gus-elephant/star-wars-episode-ix-the-IKGAVO7o5l_-TiQZIhXGPMK.1400x1400.jpg",
          "podcast": {
            "id": "f8ad755e9ec94b49bbdcb277e1216068",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/mac-gus-elephant-graveyard-wbz-am-7lv2K5dxHhj-0nKHUwIcxds.1400x1400.jpg",
            "genre_ids": [68, 265],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/mac-gus-elephant-graveyard-wbz-am-uK7twhA53dq-0nKHUwIcxds.300x300.jpg",
            "listen_score": null,
            "title_original": "Mac & Gu’s Elephant Graveyard",
            "listennotes_url":
                "https://www.listennotes.com/c/f8ad755e9ec94b49bbdcb277e1216068/",
            "title_highlighted": "Mac & Gu’s Elephant Graveyard",
            "publisher_original": "WBZ-AM",
            "publisher_highlighted": "WBZ-AM",
            "listen_score_global_rank": null
          },
          "itunes_id": 1498838293,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/mac-gus-elephant/star-wars-episode-ix-the-XFwzfSYGV-W-TiQZIhXGPMK.300x300.jpg",
          "pub_date_ms": 1571915100028,
          "guid_from_rss": "https://api.spreaker.com/episode/19632533",
          "title_original":
              "Star Wars: Episode IX - The Rise of Skywalker (Trailer Park)",
          "listennotes_url":
              "https://www.listennotes.com/e/926af8a84d79490ab2469e2ee9d26be2/",
          "audio_length_sec": 1060,
          "explicit_content": true,
          "title_highlighted":
              "<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: Episode IX - The Rise of Skywalker (Trailer Park)",
          "description_original":
              "The Hot Buttered Content Boyz strap on and watch the final trailer for Star Wars: The Rise of Skywalker. What do we expect from Emperor Palpatine? Why is Kylo so wet? Did ya like those horse things?<br /><br />Join the conversation on Twitter: @MACandGUpodcast<p>See <a href=\"https://omnystudio.com/listener\">omnystudio.com/listener</a> for privacy information.</p>",
          "description_highlighted":
              "...The Hot Buttered Content Boyz strap on and watch the final trailer for <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: The Rise of Skywalker. What do we expect from Emperor Palpatine? Why is Kylo so wet? Did ya like those horse things?...",
          "transcripts_highlighted": []
        },
        {
          "id": "18e3729816fc44b8a8c0d43923900678",
          "rss": "https://feeds.feedburner.com/starwarstonight",
          "link":
              "https://podcasters.spotify.com/pod/show/star-wars-report046/episodes/The-Disney-Era-With-Amy-Ratcliffe--SWT-03-e37tl59?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/18e3729816fc44b8a8c0d43923900678/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-o5k3JOyYKG_-keG8F0BDbR5.1400x1400.jpg",
          "podcast": {
            "id": "0cc6b1705e954c7d9e60b9db137cf13a",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-o5k3JOyYKG_-keG8F0BDbR5.1400x1400.jpg",
            "genre_ids": [68],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-atDcGrxvAH--keG8F0BDbR5.300x300.jpg",
            "listen_score": 35,
            "title_original":
                "Star Wars Tonight, A Nightly Countdown to The Last Jedi",
            "listennotes_url":
                "https://www.listennotes.com/c/0cc6b1705e954c7d9e60b9db137cf13a/",
            "title_highlighted":
                "Star Wars Tonight, A Nightly Countdown to The Last Jedi",
            "publisher_original": "Star Wars",
            "publisher_highlighted": "Star Wars",
            "listen_score_global_rank": "3%"
          },
          "itunes_id": 1059274300,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-atDcGrxvAH--keG8F0BDbR5.300x300.jpg",
          "pub_date_ms": 1447892959057,
          "guid_from_rss": "http://www.starwarsreport.com/?p=13674",
          "title_original": "The Disney Era With Amy Ratcliffe – SWT #03",
          "listennotes_url":
              "https://www.listennotes.com/e/18e3729816fc44b8a8c0d43923900678/",
          "audio_length_sec": 766,
          "explicit_content": false,
          "title_highlighted": "The Disney Era With Amy Ratcliffe – SWT #03",
          "description_original":
              "<p>Riley and Amy talk about the ramifications of the Disney ownership of the franchise on this, the 3rd episode of Star Wars Tonight!</p>\n<p><a href=\"https://starwarsreport.com/wp-content/uploads/2015/11/swt.jpg\"><img alt=\"swt\" class=\"aligncenter  wp-image-13648\" height=\"554\" src=\"https://starwarsreport.com/wp-content/uploads/2015/11/swt-1024x1024.jpg\" width=\"554\" /></a></p>\n<p><em><strong>You can show your support of the </strong></em><strong><em>Star Wars Tonight</em> </strong><em><strong>podcast by becoming a Patron at <a href=\"http://www.patreon.com/starwarsreport\" target=\"_blank\">www.patreon.com/starwarsreport</a></strong></em></p>\n<p>Find Amy on – you know – <a href=\"http://www.starwars.com/news/contributor/aratcliffe\">starwars.com</a> as well as her <a href=\"https://twitter.com/amy_geek\">Twitter</a>.</p>\n<p><a href=\"https://starwarsreport.com/wp-content/uploads/2015/11/11849130_1514917188800559_144370970_n.jpg\"><img alt=\"11849130_1514917188800559_144370970_n\" class=\"wp-image-13606 alignleft\" height=\"269\" src=\"https://starwarsreport.com/wp-content/uploads/2015/11/11849130_1514917188800559_144370970_n-1024x1024.jpg\" width=\"269\" /></a></p>\n<p><a href=\"https://starwarsreport.com/wp-content/uploads/2015/09/2015-09-05-14.04.19-e1447719525556.jpg\"><img alt=\"2015-09-05 14.04.19\" class=\"wp-image-12882 alignleft\" height=\"270\" src=\"https://starwarsreport.com/wp-content/uploads/2015/09/2015-09-05-14.04.19-e1447719525556-1024x903.jpg\" width=\"306\" /></a></p>\n<p> </p>\n<p>This week’s topics include:<span id=\"more-13674\"></span></p>\n<ul>\n<li>The ramifications of the Disney ownership of the franchise</li>\n<li>Star Wars at the Parks</li>\n<li>And more!</li>\n</ul>\n<h2>Get the Show:</h2>\n<ul>\n<li>Download the mp3 <a href=\"http://www.podtrac.com/pts/redirect.mp3/www.starwarsreport.com/starwarstonight/starwarstonight3.mp3\" target=\"_blank\" title=\"Many Bothans died to bring you this download....\">HERE</a>: (Right-click and “save as”)</li>\n<li>Also, for exclusive updates and content, be sure to subscribe to our <a href=\"http://starwarsreport.us2.list-manage1.com/subscribe?u=91b29d46987bdc47182dd8552&id=c79077d131\">mailing list! </a></li>\n<li>Be sure to jump below to subscribe to the show.</li>\n</ul>\n<h3><a href=\"mailto:starwarstonight@gmail.com\">Email</a>:         <em><a href=\"mailto:starwarstonight@gmail.com\">starwarstonight@gmail.com</a></em><br />\n<a href=\"https://www.facebook.com/starwarsreport\">Facebook</a>: <a href=\"http://twitter.com/starwarstonight\"> <em>facebook.com/starwarsreport</em><br />\nTwitter</a>:      <a href=\"http://twitter.com/starwarstonight\"><em>twitter.com/starwarstonight</em></a><br />\n<a href=\"starwarsreport.com/starwarstonightitunes\"><strong>iTunes</strong></a><em>:     <a href=\"starwarsreport.com/starwarstonightitunes\">starwarsreport.com/starwarstonightitunes</a><br />\n<em><a class=\"hs-rss-link\" href=\"http://feeds.feedburner.com/starwarstonight\">RSS FEED: feeds.feedburner.com/starwarstonight</a></em></em></h3>",
          "description_highlighted":
              "...Riley and Amy talk about the ramifications of the Disney ownership of the franchise on this, the 3rd episode of <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> Tonight!...",
          "transcripts_highlighted": []
        },
        {
          "id": "85c09f62d7004a11a38d3ca103512ed9",
          "rss": "https://feeds.feedburner.com/starwarstonight",
          "link":
              "https://podcasters.spotify.com/pod/show/star-wars-report046/episodes/That-Rey-Moment--SWT-62-e37tl5f?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/85c09f62d7004a11a38d3ca103512ed9/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-o5k3JOyYKG_-keG8F0BDbR5.1400x1400.jpg",
          "podcast": {
            "id": "0cc6b1705e954c7d9e60b9db137cf13a",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-o5k3JOyYKG_-keG8F0BDbR5.1400x1400.jpg",
            "genre_ids": [68],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-atDcGrxvAH--keG8F0BDbR5.300x300.jpg",
            "listen_score": 35,
            "title_original":
                "Star Wars Tonight, A Nightly Countdown to The Last Jedi",
            "listennotes_url":
                "https://www.listennotes.com/c/0cc6b1705e954c7d9e60b9db137cf13a/",
            "title_highlighted":
                "Star Wars Tonight, A Nightly Countdown to The Last Jedi",
            "publisher_original": "Star Wars",
            "publisher_highlighted": "Star Wars",
            "listen_score_global_rank": "3%"
          },
          "itunes_id": 1059274300,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/star-wars-tonight-a-nightly-countdown-to-atDcGrxvAH--keG8F0BDbR5.300x300.jpg",
          "pub_date_ms": 1512997914005,
          "guid_from_rss": "http://www.starwarsreport.com/?p=20412",
          "title_original": "That Rey Moment… – SWT #62",
          "listennotes_url":
              "https://www.listennotes.com/e/85c09f62d7004a11a38d3ca103512ed9/",
          "audio_length_sec": 1228,
          "explicit_content": false,
          "title_highlighted": "That Rey Moment… – SWT #62",
          "description_original":
              "<p>Riley is joined by Bruce to chat about the latest and greatest in the world of Star Wars!</p>\n<p>Star Wars Tonight is now available on <a href=\"https://itunes.apple.com/us/podcast/star-wars-tonight-nightly/id1059274300?mt=2\">iTunes</a>!</p>\n<p><a href=\"https://itunes.apple.com/us/podcast/star-wars-tonight-nightly/id1059274300?mt=2\"><img alt=\"subscribe_on_itunes_badge\" class=\"aligncenter size-full wp-image-13807\" height=\"167\" src=\"https://starwarsreport.com/wp-content/uploads/2015/11/subscribe_on_itunes_badge.png\" width=\"458\" /></a></p>\n<p><em><strong>You can show your support of the </strong></em><strong><em>Star Wars Tonight</em> </strong><em><strong>podcast by becoming a Patron at <a href=\"http://www.patreon.com/starwarsreport\" target=\"_blank\">www.patreon.com/starwarsreport</a> </strong></em>On Fridays, we’re recording a bonus 5th episode for our supporters at all levels!</p>\n<p><a href=\"https://www.patreon.com/starwarsreport?ty=h\"><img alt=\"support-us-on-patreon\" class=\"aligncenter wp-image-13808\" height=\"157\" src=\"https://starwarsreport.com/wp-content/uploads/2015/11/support-us-on-patreon.jpg\" width=\"503\" /></a></p>\n<p>Tonight’s topics include:</p>\n<ul>\n<li>A look at the final tv spots.</li>\n</ul>\n<h2>Get the Show:</h2>\n<ul>\n<ul>\n<ul>\n<li>Download the mp3 <a href=\"http://www.podtrac.com/pts/redirect.mp3/www.starwarsreport.com/starwarstonight/starwarstonight62.mp3\" target=\"_blank\">HERE</a>: (Right-click and “save as”)</li>\n<li>Also, for exclusive updates and content, be sure to subscribe to our <a href=\"http://starwarsreport.us2.list-manage1.com/subscribe?u=91b29d46987bdc47182dd8552&id=c79077d131\">mailing list! </a></li>\n<li>Be sure to jump below to subscribe to the show.</li>\n</ul>\n</ul>\n</ul>\n<h3><a href=\"mailto:starwarstonight@gmail.com\">Email</a>:         <em><a href=\"mailto:starwarstonight@gmail.com\">starwarstonight@gmail.com</a></em><br />\n<a href=\"https://www.facebook.com/starwarsreport\">Facebook</a>: <a href=\"http://twitter.com/starwarstonight\"> <em>facebook.com/starwarsreport</em><br />\nTwitter</a>:      <em><a href=\"http://twitter.com/starwarstonight\">twitter.com/starwarstonight<br />\n</a></em><a href=\"https://starwarsreport.com/starwarstonightitunes\"><strong>iTunes</strong></a><em>:     <a href=\"https://starwarsreport.com/starwarstonightitunes\">starwarsreport.com/starwarstonightitunes<br />\n</a></em><em><em><a class=\"hs-rss-link\" href=\"http://feeds.feedburner.com/starwarstonight\">RSS FEED: feeds.feedburner.com/starwarstonight</a></em></em></h3>",
          "description_highlighted":
              "...Riley is joined by Bruce to chat about the latest and greatest in the world of <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>!\n\n<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> Tonight is now available on iTunes!...",
          "transcripts_highlighted": []
        },
        {
          "id": "8674fefc33944ab59c5a5d29d9a615d3",
          "rss": "https://feed.podbean.com/bingemovies/feed.xml",
          "link":
              "https://bingemovies.podbean.com/e/star-wars-the-rise-of-skywalker-predictions/?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/8674fefc33944ab59c5a5d29d9a615d3/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/binge-movies-rankings-and-reviews-binge-qNb9xA7-XH0--SV0Wm8zkPe.1400x1400.jpg",
          "podcast": {
            "id": "1d8c352223814362a6bc3731ce875b44",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/binge-movies-rankings-and-reviews-binge-qNb9xA7-XH0--SV0Wm8zkPe.1400x1400.jpg",
            "genre_ids": [68],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/binge-movies-rankings-and-reviews-binge-n14Az8Idb79--SV0Wm8zkPe.300x300.jpg",
            "listen_score": 36,
            "title_original": "Binge Movies: Rankings and Reviews",
            "listennotes_url":
                "https://www.listennotes.com/c/1d8c352223814362a6bc3731ce875b44/",
            "title_highlighted": "Binge Movies: Rankings and Reviews",
            "publisher_original": "Binge Movies",
            "publisher_highlighted": "Binge Movies",
            "listen_score_global_rank": "2.5%"
          },
          "itunes_id": 1448206267,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/binge-movies-rankings-and-reviews-binge-n14Az8Idb79--SV0Wm8zkPe.300x300.jpg",
          "pub_date_ms": 1576275117098,
          "guid_from_rss":
              "bingemovies.podbean.com/star-wars-the-rise-of-skywalker-predictions-7a10af7a2235eb82826cf67fa1fbd065",
          "title_original": "Star Wars: The Rise of Skywalker Predictions",
          "listennotes_url":
              "https://www.listennotes.com/e/8674fefc33944ab59c5a5d29d9a615d3/",
          "audio_length_sec": 630,
          "explicit_content": true,
          "title_highlighted":
              "<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: The Rise of Skywalker Predictions",
          "description_original":
              "<p>In the final days before Episode IX, under contractural duress, Jason gives his predictions for Star Wars: The Rise of Skywalker. \n\n\nHost: Jason </p>\n\n<p>Twitter: <a href='/bingemovies/episode/twitter.com/patandjason%20'>@patandjason</a></p>",
          "description_highlighted":
              "...In the final days before Episode IX, under contractural duress, Jason gives his predictions for <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span>: The Rise of Skywalker. \n\n\nHost: Jason \n\n\nTwitter: @patandjason...",
          "transcripts_highlighted": []
        },
        {
          "id": "88aafacf7c584a068e2ac3c526a4fb10",
          "rss": "https://feeds.feedburner.com/TheRandomCityPodcast",
          "link":
              "http://www.randomcitypodcast.com?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/88aafacf7c584a068e2ac3c526a4fb10/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.1400x1400.jpg",
          "podcast": {
            "id": "34015aaa0ce24f5da3c6a194f825e296",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.1400x1400.jpg",
            "genre_ids": [68, 133],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.300x300.jpg",
            "listen_score": null,
            "title_original": "The Random City Podcast",
            "listennotes_url":
                "https://www.listennotes.com/c/34015aaa0ce24f5da3c6a194f825e296/",
            "title_highlighted": "The Random City Podcast",
            "publisher_original": "Jimmy In GA",
            "publisher_highlighted": "Jimmy In GA",
            "listen_score_global_rank": null
          },
          "itunes_id": 309479802,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.300x300.jpg",
          "pub_date_ms": 1503582300024,
          "guid_from_rss":
              "https://www.jimmytucker.net/randomcitypodcast/rcp_074.mp3",
          "title_original":
              "Episode 74 - 9.18  My Top 10 10th Anniversaries Movies",
          "listennotes_url":
              "https://www.listennotes.com/e/88aafacf7c584a068e2ac3c526a4fb10/",
          "audio_length_sec": 1362,
          "explicit_content": false,
          "title_highlighted":
              "Episode 74 - 9.18  My Top 10 10th Anniversaries Movies",
          "description_original":
              "In the 74th episode of the Random City Podcast, in random chatter, I briefly discuss the possible Obiwan Kenobi movie, Star Wars fatigue, and T2 in 3D, and during the random selection I count down my My Top 10 10th Anniversaries Movies!  Want to listen to the latest Star Wars novel for free?  If you're new to Audible, you can sign-up for a free trial of Audible, at http://audible.randomcitypodcast.com, to get TWO FREE audio books!  The two free audio books are yours to keep, even if you cancel your membership during or after your free trail of the service.  The episode is available now, in Google Play, iTunes, Stitcher, the Satchel Player, and YouTube.  I would greatly appreciate your ratings and reviews, on any of those platforms.  For more information please visit http://www.RandomCityPodcast.com.  Follow us on Twitter at http://www.twitter.com/randomcity, and follow us on Instagram at http://www.instagram.com/randomcitypodcast.  E-mail us at randomcitypodcast@gmail.com.",
          "description_highlighted":
              "...In the 74th episode of the Random City Podcast, in random chatter, I briefly discuss the possible Obiwan Kenobi movie, <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> fatigue, and T2 in 3D, and during the random selection I count down my My...",
          "transcripts_highlighted": []
        },
        {
          "id": "3db4eb8ba2344106a49d0cb63a9110be",
          "rss": "https://feeds.feedburner.com/TheRandomCityPodcast",
          "link":
              "http://www.randomcitypodcast.com?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/3db4eb8ba2344106a49d0cb63a9110be/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.1400x1400.jpg",
          "podcast": {
            "id": "34015aaa0ce24f5da3c6a194f825e296",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.1400x1400.jpg",
            "genre_ids": [68, 133],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.300x300.jpg",
            "listen_score": null,
            "title_original": "The Random City Podcast",
            "listennotes_url":
                "https://www.listennotes.com/c/34015aaa0ce24f5da3c6a194f825e296/",
            "title_highlighted": "The Random City Podcast",
            "publisher_original": "Jimmy In GA",
            "publisher_highlighted": "Jimmy In GA",
            "listen_score_global_rank": null
          },
          "itunes_id": 309479802,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/the-random-city-podcast-jimmy-in-ga-nLzbh_3pY9m.300x300.jpg",
          "pub_date_ms": 1417317960046,
          "guid_from_rss":
              "https://www.jimmytucker.net/randomcitypodcast/RCP052.mp3",
          "title_original":
              "Episode 52 - 6.07 Star Wars The Force Awakens Trailer",
          "listennotes_url":
              "https://www.listennotes.com/e/3db4eb8ba2344106a49d0cb63a9110be/",
          "audio_length_sec": 1343,
          "explicit_content": false,
          "title_highlighted":
              "Episode 52 - 6.07 <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> The Force Awakens Trailer",
          "description_original":
              "In this episode of the Random City Podcast, I breifly discuss the new Star Wars The Force Awakens Trailer.  http://www.RandomCityPodcast.com - twitter.com/randomcity - randomcitypodcast@gmail.com",
          "description_highlighted":
              "...In this episode of the Random City Podcast, I breifly discuss the new <span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> The Force Awakens Trailer.  http://www.RandomCityPodcast.com - twitter.com/randomcity - randomcitypodcast@gmail.com...",
          "transcripts_highlighted": []
        },
        {
          "id": "8340a9b6e9994997bdad9e979a26ff88",
          "rss": "https://lezgeekoutcast.libsyn.com/rss",
          "link":
              "https://lezgeekoutcast.libsyn.com/episode-15-mass-effect?utm_source=listennotes.com&utm_campaign=Listen+Notes&utm_medium=website",
          "audio":
              "https://audio.listennotes.com/e/p/8340a9b6e9994997bdad9e979a26ff88/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/lez-geek-outcast-andi-marquette-and-lise-3Sje9TKWNos-bcyE7Yx_ehv.1400x1400.jpg",
          "podcast": {
            "id": "2bdba2e3c8ca45fba4a23cfce962c886",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/lez-geek-outcast-andi-marquette-and-lise-3Sje9TKWNos-bcyE7Yx_ehv.1400x1400.jpg",
            "genre_ids": [68, 100, 122],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/lez-geek-outcast-andi-marquette-and-lise-8u4t15MYSFZ-bcyE7Yx_ehv.300x300.jpg",
            "listen_score": 26,
            "title_original": "Lez Geek Out!cast",
            "listennotes_url":
                "https://www.listennotes.com/c/2bdba2e3c8ca45fba4a23cfce962c886/",
            "title_highlighted": "Lez Geek Out!cast",
            "publisher_original": "lisemactague",
            "publisher_highlighted": "lisemactague",
            "listen_score_global_rank": "10%"
          },
          "itunes_id": 1447897894,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/lez-geek-outcast-andi-marquette-and-lise-8u4t15MYSFZ-bcyE7Yx_ehv.300x300.jpg",
          "pub_date_ms": 1504022400141,
          "guid_from_rss": "bbf71b4c6db64160866807b52abc2618",
          "title_original": "Episode 15: Mass Effect",
          "listennotes_url":
              "https://www.listennotes.com/e/8340a9b6e9994997bdad9e979a26ff88/",
          "audio_length_sec": 1141,
          "explicit_content": true,
          "title_highlighted": "Episode 15: Mass Effect",
          "description_original":
              "<p>In this episode Lise is joined by Andy Meadeson, aspiring author and total <em>Mass Effect</em> fan girl. An engineer by day, Andy likes to write or go adventuring when she's not gaming.</p> <p>About <em>Mass Effect</em> :</p> <p>As Commander Shepard, rise to become the galaxy's most elite soldier and lead an all-out war to stop an ancient and ruthless enemy: the Reapers. With over 75 hours of content and more than 300 awards, one of gaming's most acclaimed franchises is available for the first time in a premium foiled box set.</p> <p>Heart-pounding action meets gripping interactive storytelling where you decide how your unique story unfolds. Assemble and lead your team aboard the SSV Normandy, the most advanced ship in the galaxy, and travel to distant and unexplored star systems. On your journey, meet a cast of intriguing characters each with their own story to tell. Wield powerful weapons and customize them with upgrades to create new and devastating attacks. All the thrilling action and your decisions culminate into a heroic battle against the greatest threat ever known.</p> <p>The fate of the galaxy lies in your hands - how will you chose to fight for it?</p> <p><a href=\"http://amzn.to/2wkLPeB\" rel=\"noopener\" target=\"_blank\">You can get the game on Amazon</a></p>",
          "description_highlighted":
              "...Assemble and lead your team aboard the SSV Normandy, the most advanced ship in the galaxy, and travel to distant and unexplored <span class=\"ln-search-highlight\">star</span> systems....",
          "transcripts_highlighted": []
        },
        {
          "id": "776a4fbc8cc04318acef9a3d6a933a24",
          "rss": "http://indiehousesf.com/feed/podcast",
          "link":
              "http://indiehousesf.com/podcast/richard-levien-s01e01/?utm_source=listennotes.com&utm_medium=website&utm_campaign=Listen+Notes",
          "audio":
              "https://audio.listennotes.com/e/p/776a4fbc8cc04318acef9a3d6a933a24/",
          "image":
              "https://cdn-images-3.listennotes.com/podcasts/the-indiehouse-sf-interviews-lCONkI8vtXd-pReQwzyaj8F.1400x1400.jpg",
          "podcast": {
            "id": "4d485d7d2e7741708c9267b3888423e3",
            "image":
                "https://cdn-images-3.listennotes.com/podcasts/the-indiehouse-sf-interviews-lCONkI8vtXd-pReQwzyaj8F.1400x1400.jpg",
            "genre_ids": [124, 100, 122, 68],
            "thumbnail":
                "https://cdn-images-3.listennotes.com/podcasts/the-indiehouse-sf-interviews-UV3uYgXK7ai-pReQwzyaj8F.300x300.jpg",
            "listen_score": null,
            "title_original": "The indieHouse SF Interviews",
            "listennotes_url":
                "https://www.listennotes.com/c/4d485d7d2e7741708c9267b3888423e3/",
            "title_highlighted": "The indieHouse SF Interviews",
            "publisher_original": "indieHouse SF",
            "publisher_highlighted": "indieHouse SF",
            "listen_score_global_rank": null
          },
          "itunes_id": 1182597780,
          "thumbnail":
              "https://cdn-images-3.listennotes.com/podcasts/the-indiehouse-sf-interviews-UV3uYgXK7ai-pReQwzyaj8F.300x300.jpg",
          "pub_date_ms": 1477979376009,
          "guid_from_rss": "http://indiehousesf.com/?post_type=podcast&p=726",
          "title_original": "Richard Levien – S01E01",
          "listennotes_url":
              "https://www.listennotes.com/e/776a4fbc8cc04318acef9a3d6a933a24/",
          "audio_length_sec": 618,
          "explicit_content": true,
          "title_highlighted": "Richard Levien – S01E01",
          "description_original":
              "<div class=\"su-row\"><div class=\"su-column su-column-size-1-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\"><a href=\"http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo.png\"><img loading=\"lazy\" class=\"alignnone wp-image-723 size-medium\" src=\"http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-300x300.png\" alt=\"Fichard Levien - SF Filmmaker\" width=\"300\" height=\"300\" srcset=\"http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-300x300.png 300w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-150x150.png 150w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-768x768.png 768w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-1024x1024.png 1024w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-250x250.png 250w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo-174x174.png 174w, http://indiehousesf.com/wp-content/uploads/2016/10/Richard-Levien-podcast-logo.png 1400w\" sizes=\"(max-width: 300px) 100vw, 300px\" /></a></p>\n<div class=\"su-lightbox-content su-u-trim \" id=\"podcast-player-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n        <div class=\"wp-playlist wp-video-playlist wp-playlist-dark\">\n                                    <video controls=\"controls\" preload=\"none\" width=\"618\" height=\"348\"></video>\n                    \n                \n                <div class=\"wp-playlist-next\"></div>\n                <div class=\"wp-playlist-prev\"></div>\n\n                <noscript>\n                <ol>\n                    <li>http://indiehousesf.com/podcast-player/726/richard-levien-s01e01.mp4</li>                </ol>\n                </noscript>\n                <script type=\"application/json\" class=\"wp-playlist-script\">{\"type\":\"video\",\"tracklist\":false,\"tracknumbers\":false,\"images\":true,\"artists\":false,\"tracks\":[{\"src\":\"http:\\/\\/indiehousesf.com\\/podcast-player\\/726\\/richard-levien-s01e01.mp4\",\"type\":\"video\\/mp4\",\"caption\":\"Richard Levien \\u2013 S01E01\",\"title\":\"This is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the past fundraising campaign for Richard's first feature film.\",\"description\":\"<a href=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo.png\\\"><img class=\\\"alignnone wp-image-723 size-medium\\\" src=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo-300x300.png\\\" alt=\\\"Fichard Levien - SF Filmmaker\\\" width=\\\"300\\\" height=\\\"300\\\" \\/><\\/a>\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nLaunch player[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nPlay audio[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\nDownload[\\/su_button]\\r\\n\\r\\nSubscribe[\\/su_button]\\r\\n\\r\\n\\r\\n\\r\\nThis episode was made possible by:\\r\\n\\r\\n<a href=\\\"#\\\">Jason Wolos[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Bob Elvin[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Shane King[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Daniel Teixeira-Gomes[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Jackie Grieff[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Feneyda Guerrero[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Tommy Wenk[\\/su_lightbox]<\\/a>\\r\\n\\r\\n\\r\\n<h3>Jackie Grieff<\\/h3>\\r\\nJackie Grieff is a freelance editor and After Affects designer. She is working on her first documentary.\\r\\n\\r\\nPersonal Site:\\r\\n<a href=\\\"http:\\/\\/www.jackiegrieff.com\\/\\\">http:\\/\\/www.jackiegrieff.com\\/<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Jason Wolos<\\/h3>\\r\\nJason Wolos is a producer, director, and cameraman who runs Fine Dining Video Productions. He has produced and shot numerous projects for major corporations, film festivals, and independent productions that have screened on platforms from the Sundance Channel to 60 Minutes to Netflix, as well as many film festivals.\\r\\n\\r\\nHis recent independent feature film, Trattoria, starring Tony Denison (Major Crimes, The Closer) and John Patrick Amedori (Gossip Girl) was released worldwide on VOD and DVD in 2013.\\r\\n\\r\\nThis year he launched IndieHouseSF, a resource space for independent filmmakers and the independent filming community in San Francisco. He has two scripts and a video podcast in development.\\r\\n\\r\\nJason\\u2019s IMDb Page:\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2014535\\\">http:\\/\\/www.imdb.com\\/name\\/nm2014535<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Bob Elvin<\\/h3>\\r\\n<strong>Robert Elvin<\\/strong> holds degrees from the University of Minnesota (BA), City College of San Francisco (AA) and the San Francisco Art Institute (BFA). He has photographed and filmed in the Bay Area since 1983. Since 1988 he has been a lighting instructor at various institutions including the San Francisco Photography Center, Rayko Photo Center and The Academy of Art.\\r\\n\\r\\n<span style=\\\"font-weight: 400;\\\">For the last ten years he has worked primarily with motion picture lighting and has been the principal technical support person for Photographers Lighting in San Francisco. Bob has also appeared in the credits of numerous independent productions; most recently Coffee and Languages' production \\\"Love and Demons\\\" in 2014 and \\\"reVisions\\\", \\u00a0released in October of 2016.<\\/span>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Shane King<\\/h3>\\r\\nShane King has spent 20 years honing his production and editing skills working in the corporate, broadcast, nonprofit and documentary worlds. He\\u2019s used his prodigiously artful eye for everything from run and gun shoots, to 40 person crews on location in downtown San Francisco.\\r\\n\\r\\nShane is also one of the owner\\/operators at <a href=\\\"http:\\/\\/j.mp\\/2eCx6Tw\\\">Mission Pictures<\\/a>.\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Daniel Teixeira-Gomes<\\/h3>\\r\\nDan is an award winning media producer & technology innovator. You may have seen one of his indie feature films - the most recent of which, <a href=\\\"http:\\/\\/www.coffeeandlanguage.com\\/revisions.html\\\"><em>reVisions<\\/em><\\/a>, recently had it's world premiere in SF - or used the services from one of the institutions at which he has done pioneering work.\\r\\n\\r\\nDan's personal site\\r\\n<a href=\\\"http:\\/\\/TheFarEdge.com\\\">TheFarEdge.com<\\/a>\\r\\n\\r\\n<strong>LinkedIn<\\/strong>\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/dangomes\\\">https:\\/\\/www.linkedin.com\\/in\\/dangomes<\\/a>\\r\\n\\r\\n<strong>IMDb<\\/strong>\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/\\\">http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/<\\/a>\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Feneyda Guerrero<\\/h3>\\r\\nFeneyda is interning with indieHouse while she attends University of San Francisco for\\r\\nMedia Studies and Film.\\r\\n\\r\\nLinkedIn\\u00a0Profile:\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero-78548b87\\\">https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Tommy Wenk<\\/h3>\\r\\nTommy is interning with indieHouse while attending University of San Francisco.\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_column]\\r\\n\\r\\n\\r\\n<h2>Richard Levien Interview<\\/h2>\\r\\n<h3>IndieHouse SF Podcast<\\/h3>\\r\\nThis is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the now completed fundraising campaign for Richard's first feature film: COLLISIONS, but we're sure you\\u2019ll enjoy it. Thanks for watching.\\r\\n<h3>IndieHouse SF Interview: Richard Levien<\\/h3>\\r\\nRichard Levien has\\u00a0been writing, directing and editing films over a decade, and is\\u00a0drawn to making films about issues that he\\u00a0cares about deeply.\\r\\n\\r\\nHis\\u00a0short <em>Immersion<\\/em>, about a ten-year-old boy from Mexico who speaks no English and struggles to fit in at his new school in the U.S., premiered at Slamdance in 2009. <em>Immersion<\\/em> won the \\u201cNo Violence\\u201d award at the Ann Arbor film festival, and \\\"Best Bay Area\\\" short at the San Francisco International Film Festival (SFIFF).\\r\\n<h3>First Thing<\\/h3>\\r\\nIn prior lives, Richard was a biologist and a rock and roll band's lead guitarist.\\r\\n<h3>Media Minute<\\/h3>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\"><img class=\\\"alignleft \\\" src=\\\"https:\\/\\/c1.iggcdn.com\\/indiegogo-media-prod-cld\\/image\\/upload\\/c_fill,f_auto,h_240,w_320\\/v1476684385\\/oerosdighydvov2gro58.jpg\\\" alt=\\\"Collisions Indiegogo campaign\\\" width=\\\"125\\\" height=\\\"94\\\" \\/><\\/a> <strong>Collisions<\\/strong>\\r\\nHelp Richard finish his film about a 12-year-old girl facing the arrest of her mom by immigration police!\\r\\n\\r\\ngo fund it Now![\\/su_button]\\r\\n\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Things<\\/h3>\\r\\n<ul>\\r\\n \\t<li>His wife, Zareen<\\/li>\\r\\n \\t<li>His two young children<\\/li>\\r\\n \\t<li>His creative life<\\/li>\\r\\n \\t<li>Working with really sweet and lovely people<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Films<\\/h3>\\r\\n<ul>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0076759\\/\\\">Star Wars<\\/a>\\u00a0(1977)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0082971\\/\\\">Raiders of The Lost Ark<\\/a> (1981)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0092610\\/\\\">Bad Taste<\\/a> (1987)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt1133989\\/\\\">Medicine for Melancholy<\\/a> (2008)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt3062414\\/\\\">Manos sucias<\\/a> (2014)<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n\\r\\n<h3>Useful links<\\/h3>\\r\\n<ul>\\r\\n \\t<li><strong>Fund Collisions'\\u00a0<\\/strong>Indiegogo campaign\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\">https:\\/\\/www.indiegogo.com\\/projects\\/collisions<\\/a><\\/li>\\r\\n \\t<li><strong>Some early work<\\/strong>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2erMXnO\\\">http:\\/\\/www.immersionfilm.com\\r\\n<\\/a><a href=\\\"https:\\/\\/vimeo.com\\/14122244\\\">Store Wars - The Short<\\/a><\\/li>\\r\\n \\t<li>You can<strong> contact Richard <\\/strong>via email\\r\\n<a href=\\\"https:\\/\\/mail.google.com\\/mail\\/?view=cm&fs=1&tf=1&to=richard.levien@gmail.com\\\" target=\\\"_blank\\\">richard.levien@gmail.com<\\/a>\\r\\nor on his site\\u00a0<a href=\\\"http:\\/\\/j.mp\\/2eBPjR7\\\">http:\\/\\/whybotherproductions.com<\\/a><\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\",\"meta\":[],\"dimensions\":{\"original\":[],\"resized\":{\"width\":618,\"height\":348}},\"image\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo.jpg\",\"width\":1920,\"height\":1080},\"thumb\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo-150x150.jpg\",\"width\":150,\"height\":150}}]}</script>\n\n            \n        </div>\n\t\t\n</div>\n<span class=\"su-lightbox\" data-mfp-src=\"#podcast-player-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">\n<a href=\"#\" class=\"su-button su-button-style-default su-button-wide\" style=\"color:#FFFFFF;background-color:#000000;border-color:#000000;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px\" target=\"_self\"><span style=\"color:#FFFFFF;padding:7px 22px;font-size:17px;line-height:26px;border-color:#4d4d4d;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px;text-shadow:none;-moz-text-shadow:none;-webkit-text-shadow:none\"><i class=\"sui sui-play\" style=\"font-size:17px;color:#FFFFFF\"></i> Launch player</span></a>\n</span>\n<div class=\"su-lightbox-content su-u-trim \" id=\"audio-player-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n        <div class=\"wp-playlist wp-audio-playlist wp-playlist-dark\">\n                                    <audio controls=\"controls\" preload=\"none\" width=\"618\"></audio>\n                    \n                                    <div class=\"wp-playlist-current-item\"></div>\n                \n                <div class=\"wp-playlist-next\"></div>\n                <div class=\"wp-playlist-prev\"></div>\n\n                <noscript>\n                <ol>\n                    <li>http://indiehousesf.com/podcast-player/726/richard-levien-s01e01.mp4</li>                </ol>\n                </noscript>\n                <script type=\"application/json\" class=\"wp-playlist-script\">{\"type\":\"audio\",\"tracklist\":false,\"tracknumbers\":false,\"images\":true,\"artists\":false,\"tracks\":[{\"src\":\"http:\\/\\/indiehousesf.com\\/podcast-player\\/726\\/richard-levien-s01e01.mp4\",\"type\":\"video\\/mp4\",\"caption\":\"Richard Levien \\u2013 S01E01\",\"title\":\"This is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the past fundraising campaign for Richard's first feature film.\",\"description\":\"<a href=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo.png\\\"><img class=\\\"alignnone wp-image-723 size-medium\\\" src=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo-300x300.png\\\" alt=\\\"Fichard Levien - SF Filmmaker\\\" width=\\\"300\\\" height=\\\"300\\\" \\/><\\/a>\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nLaunch player[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nPlay audio[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\nDownload[\\/su_button]\\r\\n\\r\\nSubscribe[\\/su_button]\\r\\n\\r\\n\\r\\n\\r\\nThis episode was made possible by:\\r\\n\\r\\n<a href=\\\"#\\\">Jason Wolos[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Bob Elvin[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Shane King[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Daniel Teixeira-Gomes[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Jackie Grieff[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Feneyda Guerrero[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Tommy Wenk[\\/su_lightbox]<\\/a>\\r\\n\\r\\n\\r\\n<h3>Jackie Grieff<\\/h3>\\r\\nJackie Grieff is a freelance editor and After Affects designer. She is working on her first documentary.\\r\\n\\r\\nPersonal Site:\\r\\n<a href=\\\"http:\\/\\/www.jackiegrieff.com\\/\\\">http:\\/\\/www.jackiegrieff.com\\/<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Jason Wolos<\\/h3>\\r\\nJason Wolos is a producer, director, and cameraman who runs Fine Dining Video Productions. He has produced and shot numerous projects for major corporations, film festivals, and independent productions that have screened on platforms from the Sundance Channel to 60 Minutes to Netflix, as well as many film festivals.\\r\\n\\r\\nHis recent independent feature film, Trattoria, starring Tony Denison (Major Crimes, The Closer) and John Patrick Amedori (Gossip Girl) was released worldwide on VOD and DVD in 2013.\\r\\n\\r\\nThis year he launched IndieHouseSF, a resource space for independent filmmakers and the independent filming community in San Francisco. He has two scripts and a video podcast in development.\\r\\n\\r\\nJason\\u2019s IMDb Page:\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2014535\\\">http:\\/\\/www.imdb.com\\/name\\/nm2014535<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Bob Elvin<\\/h3>\\r\\n<strong>Robert Elvin<\\/strong> holds degrees from the University of Minnesota (BA), City College of San Francisco (AA) and the San Francisco Art Institute (BFA). He has photographed and filmed in the Bay Area since 1983. Since 1988 he has been a lighting instructor at various institutions including the San Francisco Photography Center, Rayko Photo Center and The Academy of Art.\\r\\n\\r\\n<span style=\\\"font-weight: 400;\\\">For the last ten years he has worked primarily with motion picture lighting and has been the principal technical support person for Photographers Lighting in San Francisco. Bob has also appeared in the credits of numerous independent productions; most recently Coffee and Languages' production \\\"Love and Demons\\\" in 2014 and \\\"reVisions\\\", \\u00a0released in October of 2016.<\\/span>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Shane King<\\/h3>\\r\\nShane King has spent 20 years honing his production and editing skills working in the corporate, broadcast, nonprofit and documentary worlds. He\\u2019s used his prodigiously artful eye for everything from run and gun shoots, to 40 person crews on location in downtown San Francisco.\\r\\n\\r\\nShane is also one of the owner\\/operators at <a href=\\\"http:\\/\\/j.mp\\/2eCx6Tw\\\">Mission Pictures<\\/a>.\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Daniel Teixeira-Gomes<\\/h3>\\r\\nDan is an award winning media producer & technology innovator. You may have seen one of his indie feature films - the most recent of which, <a href=\\\"http:\\/\\/www.coffeeandlanguage.com\\/revisions.html\\\"><em>reVisions<\\/em><\\/a>, recently had it's world premiere in SF - or used the services from one of the institutions at which he has done pioneering work.\\r\\n\\r\\nDan's personal site\\r\\n<a href=\\\"http:\\/\\/TheFarEdge.com\\\">TheFarEdge.com<\\/a>\\r\\n\\r\\n<strong>LinkedIn<\\/strong>\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/dangomes\\\">https:\\/\\/www.linkedin.com\\/in\\/dangomes<\\/a>\\r\\n\\r\\n<strong>IMDb<\\/strong>\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/\\\">http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/<\\/a>\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Feneyda Guerrero<\\/h3>\\r\\nFeneyda is interning with indieHouse while she attends University of San Francisco for\\r\\nMedia Studies and Film.\\r\\n\\r\\nLinkedIn\\u00a0Profile:\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero-78548b87\\\">https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Tommy Wenk<\\/h3>\\r\\nTommy is interning with indieHouse while attending University of San Francisco.\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_column]\\r\\n\\r\\n\\r\\n<h2>Richard Levien Interview<\\/h2>\\r\\n<h3>IndieHouse SF Podcast<\\/h3>\\r\\nThis is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the now completed fundraising campaign for Richard's first feature film: COLLISIONS, but we're sure you\\u2019ll enjoy it. Thanks for watching.\\r\\n<h3>IndieHouse SF Interview: Richard Levien<\\/h3>\\r\\nRichard Levien has\\u00a0been writing, directing and editing films over a decade, and is\\u00a0drawn to making films about issues that he\\u00a0cares about deeply.\\r\\n\\r\\nHis\\u00a0short <em>Immersion<\\/em>, about a ten-year-old boy from Mexico who speaks no English and struggles to fit in at his new school in the U.S., premiered at Slamdance in 2009. <em>Immersion<\\/em> won the \\u201cNo Violence\\u201d award at the Ann Arbor film festival, and \\\"Best Bay Area\\\" short at the San Francisco International Film Festival (SFIFF).\\r\\n<h3>First Thing<\\/h3>\\r\\nIn prior lives, Richard was a biologist and a rock and roll band's lead guitarist.\\r\\n<h3>Media Minute<\\/h3>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\"><img class=\\\"alignleft \\\" src=\\\"https:\\/\\/c1.iggcdn.com\\/indiegogo-media-prod-cld\\/image\\/upload\\/c_fill,f_auto,h_240,w_320\\/v1476684385\\/oerosdighydvov2gro58.jpg\\\" alt=\\\"Collisions Indiegogo campaign\\\" width=\\\"125\\\" height=\\\"94\\\" \\/><\\/a> <strong>Collisions<\\/strong>\\r\\nHelp Richard finish his film about a 12-year-old girl facing the arrest of her mom by immigration police!\\r\\n\\r\\ngo fund it Now![\\/su_button]\\r\\n\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Things<\\/h3>\\r\\n<ul>\\r\\n \\t<li>His wife, Zareen<\\/li>\\r\\n \\t<li>His two young children<\\/li>\\r\\n \\t<li>His creative life<\\/li>\\r\\n \\t<li>Working with really sweet and lovely people<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Films<\\/h3>\\r\\n<ul>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0076759\\/\\\">Star Wars<\\/a>\\u00a0(1977)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0082971\\/\\\">Raiders of The Lost Ark<\\/a> (1981)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0092610\\/\\\">Bad Taste<\\/a> (1987)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt1133989\\/\\\">Medicine for Melancholy<\\/a> (2008)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt3062414\\/\\\">Manos sucias<\\/a> (2014)<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n\\r\\n<h3>Useful links<\\/h3>\\r\\n<ul>\\r\\n \\t<li><strong>Fund Collisions'\\u00a0<\\/strong>Indiegogo campaign\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\">https:\\/\\/www.indiegogo.com\\/projects\\/collisions<\\/a><\\/li>\\r\\n \\t<li><strong>Some early work<\\/strong>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2erMXnO\\\">http:\\/\\/www.immersionfilm.com\\r\\n<\\/a><a href=\\\"https:\\/\\/vimeo.com\\/14122244\\\">Store Wars - The Short<\\/a><\\/li>\\r\\n \\t<li>You can<strong> contact Richard <\\/strong>via email\\r\\n<a href=\\\"https:\\/\\/mail.google.com\\/mail\\/?view=cm&fs=1&tf=1&to=richard.levien@gmail.com\\\" target=\\\"_blank\\\">richard.levien@gmail.com<\\/a>\\r\\nor on his site\\u00a0<a href=\\\"http:\\/\\/j.mp\\/2eBPjR7\\\">http:\\/\\/whybotherproductions.com<\\/a><\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\",\"meta\":[],\"image\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo.jpg\",\"width\":1920,\"height\":1080},\"thumb\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo-150x150.jpg\",\"width\":150,\"height\":150}}]}</script>\n\n            \n        </div>\n\t\t\n</div>\n<span class=\"su-lightbox\" data-mfp-src=\"#audio-player-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">\n<a href=\"#\" class=\"su-button su-button-style-default su-button-wide\" style=\"color:#000000;background-color:#FFFFFF;border-color:#cccccc;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px\" target=\"_self\"><span style=\"color:#000000;padding:7px 22px;font-size:17px;line-height:26px;border-color:#ffffff;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px;text-shadow:none;-moz-text-shadow:none;-webkit-text-shadow:none\"><i class=\"sui sui-music\" style=\"font-size:17px;color:#000000\"></i> Play audio</span></a>\n</span>\n<a href=\"http://indiehousesf.com/wp-content/uploads/2016/12/IndieHouseSF-Interview---Richard-Levien---S01E01.mp4?ref=download\" class=\"su-button su-button-style-default su-button-wide\" style=\"color:#000000;background-color:#FFFFFF;border-color:#cccccc;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px\" target=\"_self\" download=\"latestepisode.mp3\"><span style=\"color:#000000;padding:7px 22px;font-size:17px;line-height:26px;border-color:#ffffff;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px;text-shadow:none;-moz-text-shadow:none;-webkit-text-shadow:none\"><i class=\"sui sui-arrow-circle-down\" style=\"font-size:17px;color:#000000\"></i> Download</span></a>\n<a href=\"http://indiehousesf.com/podcast/feed\" class=\"su-button su-button-style-default su-button-wide\" style=\"color:#FFFFFF;background-color:#000000;border-color:#000000;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px\" target=\"_self\"><span style=\"color:#FFFFFF;padding:7px 22px;font-size:17px;line-height:26px;border-color:#4d4d4d;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px;text-shadow:none;-moz-text-shadow:none;-webkit-text-shadow:none\"><i class=\"sui sui-check-square-o\" style=\"font-size:17px;color:#FFFFFF\"></i> Subscribe</span></a>\n<!-- Created with a shortcode from an AddThis plugin --><div class=\"addthis_sharing_buttons addthis_tool\"></div><!-- End of short code snippet -->\n<p>This episode was made possible by:</p>\n<p><a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#jason-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Jason Wolos</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#bob-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Bob Elvin</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#shane-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Shane King</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#dan-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Daniel Teixeira-Gomes</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#jackie-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Jackie Grieff</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#feneyda-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Feneyda Guerrero</span></a><br />\n<a href=\"#\"><span class=\"su-lightbox\" data-mfp-src=\"#tommy-crew-popup\" data-mfp-type=\"inline\" data-mobile=\"yes\">Tommy Wenk</span></a></p>\n<div class=\"su-lightbox-content su-u-trim \" id=\"jackie-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Jackie Grieff</h3>\n<p>Jackie Grieff is a freelance editor and After Affects designer. She is working on her first documentary.</p>\n<p>Personal Site:<br />\n<a href=\"http://www.jackiegrieff.com/\">http://www.jackiegrieff.com/</a><br />\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"jason-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Jason Wolos</h3>\n<p>Jason Wolos is a producer, director, and cameraman who runs Fine Dining Video Productions. He has produced and shot numerous projects for major corporations, film festivals, and independent productions that have screened on platforms from the Sundance Channel to 60 Minutes to Netflix, as well as many film festivals.</p>\n<p>His recent independent feature film, Trattoria, starring Tony Denison (Major Crimes, The Closer) and John Patrick Amedori (Gossip Girl) was released worldwide on VOD and DVD in 2013.</p>\n<p>This year he launched IndieHouseSF, a resource space for independent filmmakers and the independent filming community in San Francisco. He has two scripts and a video podcast in development.</p>\n<p>Jason’s IMDb Page:<br />\n<a href=\"http://www.imdb.com/name/nm2014535\">http://www.imdb.com/name/nm2014535</a><br />\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"bob-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Bob Elvin</h3>\n<p><strong>Robert Elvin</strong> holds degrees from the University of Minnesota (BA), City College of San Francisco (AA) and the San Francisco Art Institute (BFA). He has photographed and filmed in the Bay Area since 1983. Since 1988 he has been a lighting instructor at various institutions including the San Francisco Photography Center, Rayko Photo Center and The Academy of Art.</p>\n<p><span style=\"font-weight: 400;\">For the last ten years he has worked primarily with motion picture lighting and has been the principal technical support person for Photographers Lighting in San Francisco. Bob has also appeared in the credits of numerous independent productions; most recently Coffee and Languages’ production “Love and Demons” in 2014 and “reVisions”,  released in October of 2016.</span><br />\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"shane-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Shane King</h3>\n<p>Shane King has spent 20 years honing his production and editing skills working in the corporate, broadcast, nonprofit and documentary worlds. He’s used his prodigiously artful eye for everything from run and gun shoots, to 40 person crews on location in downtown San Francisco.</p>\n<p>Shane is also one of the owner/operators at <a href=\"http://j.mp/2eCx6Tw\">Mission Pictures</a>.<br />\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"dan-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Daniel Teixeira-Gomes</h3>\n<p>Dan is an award winning media producer & technology innovator. You may have seen one of his indie feature films – the most recent of which, <a href=\"http://www.coffeeandlanguage.com/revisions.html\"><em>reVisions</em></a>, recently had it’s world premiere in SF – or used the services from one of the institutions at which he has done pioneering work.</p>\n<p>Dan’s personal site<br />\n<a href=\"http://TheFarEdge.com\">TheFarEdge.com</a></p>\n<p><strong>LinkedIn</strong><br />\n<a href=\"https://www.linkedin.com/in/dangomes\">https://www.linkedin.com/in/dangomes</a></p>\n<p><strong>IMDb</strong><br />\n<a href=\"http://www.imdb.com/name/nm2142180/\">http://www.imdb.com/name/nm2142180/</a></p>\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"feneyda-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Feneyda Guerrero</h3>\n<p>Feneyda is interning with indieHouse while she attends University of San Francisco for<br />\nMedia Studies and Film.</p>\n<p>LinkedIn Profile:<br />\n<a href=\"https://www.linkedin.com/in/feneyda-guerrero-78548b87\">https://www.linkedin.com/in/feneyda-guerrero</a><br />\n</div>\n<div class=\"su-lightbox-content su-u-trim \" id=\"tommy-crew-popup\" style=\"display:none;width:auto;min-width:none;max-width:600px;margin-top:40px;margin-bottom:40px;padding:40px;background:#FFFFFF;color:#333333;box-shadow:0px 0px 15px #333333;text-align:center\">\n<h3>Tommy Wenk</h3>\n<p>Tommy is interning with indieHouse while attending University of San Francisco.</p>\n</div>\n<span class=\"su-qrcode su-qrcode-align-left su-qrcode-clickable\"><a href=\"http://indiehousesf.com/richard-levien\" target=\"_blank\" title=\"The indieHouse podcast interview with Richard Levien\"><img src=\"https://api.qrserver.com/v1/create-qr-code/?data=http%3A%2F%2Findiehousesf.com%2Frichard-levien%2F&size=150x150&format=png&margin=5&color=aaa4a4&bgcolor=ffffff\" alt=\"The indieHouse podcast interview with Richard Levien\" /></a></span>\n</div></div>\n<div class=\"su-column su-column-size-3-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\">\n        <div class=\"wp-playlist wp-video-playlist wp-playlist-dark\">\n                                    <video controls=\"controls\" preload=\"none\" width=\"618\" height=\"348\"></video>\n                    \n                \n                <div class=\"wp-playlist-next\"></div>\n                <div class=\"wp-playlist-prev\"></div>\n\n                <noscript>\n                <ol>\n                    <li>http://indiehousesf.com/podcast-player/726/richard-levien-s01e01.mp4</li>                </ol>\n                </noscript>\n                <script type=\"application/json\" class=\"wp-playlist-script\">{\"type\":\"video\",\"tracklist\":false,\"tracknumbers\":false,\"images\":true,\"artists\":false,\"tracks\":[{\"src\":\"http:\\/\\/indiehousesf.com\\/podcast-player\\/726\\/richard-levien-s01e01.mp4\",\"type\":\"video\\/mp4\",\"caption\":\"Richard Levien \\u2013 S01E01\",\"title\":\"This is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the past fundraising campaign for Richard's first feature film.\",\"description\":\"<a href=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo.png\\\"><img class=\\\"alignnone wp-image-723 size-medium\\\" src=\\\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/10\\/Richard-Levien-podcast-logo-300x300.png\\\" alt=\\\"Fichard Levien - SF Filmmaker\\\" width=\\\"300\\\" height=\\\"300\\\" \\/><\\/a>\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nLaunch player[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\nPlay audio[\\/su_button]\\r\\n[\\/su_lightbox]\\r\\n\\r\\nDownload[\\/su_button]\\r\\n\\r\\nSubscribe[\\/su_button]\\r\\n\\r\\n\\r\\n\\r\\nThis episode was made possible by:\\r\\n\\r\\n<a href=\\\"#\\\">Jason Wolos[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Bob Elvin[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Shane King[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Daniel Teixeira-Gomes[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Jackie Grieff[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Feneyda Guerrero[\\/su_lightbox]<\\/a>\\r\\n<a href=\\\"#\\\">Tommy Wenk[\\/su_lightbox]<\\/a>\\r\\n\\r\\n\\r\\n<h3>Jackie Grieff<\\/h3>\\r\\nJackie Grieff is a freelance editor and After Affects designer. She is working on her first documentary.\\r\\n\\r\\nPersonal Site:\\r\\n<a href=\\\"http:\\/\\/www.jackiegrieff.com\\/\\\">http:\\/\\/www.jackiegrieff.com\\/<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Jason Wolos<\\/h3>\\r\\nJason Wolos is a producer, director, and cameraman who runs Fine Dining Video Productions. He has produced and shot numerous projects for major corporations, film festivals, and independent productions that have screened on platforms from the Sundance Channel to 60 Minutes to Netflix, as well as many film festivals.\\r\\n\\r\\nHis recent independent feature film, Trattoria, starring Tony Denison (Major Crimes, The Closer) and John Patrick Amedori (Gossip Girl) was released worldwide on VOD and DVD in 2013.\\r\\n\\r\\nThis year he launched IndieHouseSF, a resource space for independent filmmakers and the independent filming community in San Francisco. He has two scripts and a video podcast in development.\\r\\n\\r\\nJason\\u2019s IMDb Page:\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2014535\\\">http:\\/\\/www.imdb.com\\/name\\/nm2014535<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Bob Elvin<\\/h3>\\r\\n<strong>Robert Elvin<\\/strong> holds degrees from the University of Minnesota (BA), City College of San Francisco (AA) and the San Francisco Art Institute (BFA). He has photographed and filmed in the Bay Area since 1983. Since 1988 he has been a lighting instructor at various institutions including the San Francisco Photography Center, Rayko Photo Center and The Academy of Art.\\r\\n\\r\\n<span style=\\\"font-weight: 400;\\\">For the last ten years he has worked primarily with motion picture lighting and has been the principal technical support person for Photographers Lighting in San Francisco. Bob has also appeared in the credits of numerous independent productions; most recently Coffee and Languages' production \\\"Love and Demons\\\" in 2014 and \\\"reVisions\\\", \\u00a0released in October of 2016.<\\/span>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Shane King<\\/h3>\\r\\nShane King has spent 20 years honing his production and editing skills working in the corporate, broadcast, nonprofit and documentary worlds. He\\u2019s used his prodigiously artful eye for everything from run and gun shoots, to 40 person crews on location in downtown San Francisco.\\r\\n\\r\\nShane is also one of the owner\\/operators at <a href=\\\"http:\\/\\/j.mp\\/2eCx6Tw\\\">Mission Pictures<\\/a>.\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Daniel Teixeira-Gomes<\\/h3>\\r\\nDan is an award winning media producer & technology innovator. You may have seen one of his indie feature films - the most recent of which, <a href=\\\"http:\\/\\/www.coffeeandlanguage.com\\/revisions.html\\\"><em>reVisions<\\/em><\\/a>, recently had it's world premiere in SF - or used the services from one of the institutions at which he has done pioneering work.\\r\\n\\r\\nDan's personal site\\r\\n<a href=\\\"http:\\/\\/TheFarEdge.com\\\">TheFarEdge.com<\\/a>\\r\\n\\r\\n<strong>LinkedIn<\\/strong>\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/dangomes\\\">https:\\/\\/www.linkedin.com\\/in\\/dangomes<\\/a>\\r\\n\\r\\n<strong>IMDb<\\/strong>\\r\\n<a href=\\\"http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/\\\">http:\\/\\/www.imdb.com\\/name\\/nm2142180\\/<\\/a>\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Feneyda Guerrero<\\/h3>\\r\\nFeneyda is interning with indieHouse while she attends University of San Francisco for\\r\\nMedia Studies and Film.\\r\\n\\r\\nLinkedIn\\u00a0Profile:\\r\\n<a href=\\\"https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero-78548b87\\\">https:\\/\\/www.linkedin.com\\/in\\/feneyda-guerrero<\\/a>\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n<h3>Tommy Wenk<\\/h3>\\r\\nTommy is interning with indieHouse while attending University of San Francisco.\\r\\n\\r\\n[\\/su_lightbox_content]\\r\\n\\r\\n\\r\\n\\r\\n[\\/su_column]\\r\\n\\r\\n\\r\\n<h2>Richard Levien Interview<\\/h2>\\r\\n<h3>IndieHouse SF Podcast<\\/h3>\\r\\nThis is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the now completed fundraising campaign for Richard's first feature film: COLLISIONS, but we're sure you\\u2019ll enjoy it. Thanks for watching.\\r\\n<h3>IndieHouse SF Interview: Richard Levien<\\/h3>\\r\\nRichard Levien has\\u00a0been writing, directing and editing films over a decade, and is\\u00a0drawn to making films about issues that he\\u00a0cares about deeply.\\r\\n\\r\\nHis\\u00a0short <em>Immersion<\\/em>, about a ten-year-old boy from Mexico who speaks no English and struggles to fit in at his new school in the U.S., premiered at Slamdance in 2009. <em>Immersion<\\/em> won the \\u201cNo Violence\\u201d award at the Ann Arbor film festival, and \\\"Best Bay Area\\\" short at the San Francisco International Film Festival (SFIFF).\\r\\n<h3>First Thing<\\/h3>\\r\\nIn prior lives, Richard was a biologist and a rock and roll band's lead guitarist.\\r\\n<h3>Media Minute<\\/h3>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\"><img class=\\\"alignleft \\\" src=\\\"https:\\/\\/c1.iggcdn.com\\/indiegogo-media-prod-cld\\/image\\/upload\\/c_fill,f_auto,h_240,w_320\\/v1476684385\\/oerosdighydvov2gro58.jpg\\\" alt=\\\"Collisions Indiegogo campaign\\\" width=\\\"125\\\" height=\\\"94\\\" \\/><\\/a> <strong>Collisions<\\/strong>\\r\\nHelp Richard finish his film about a 12-year-old girl facing the arrest of her mom by immigration police!\\r\\n\\r\\ngo fund it Now![\\/su_button]\\r\\n\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Things<\\/h3>\\r\\n<ul>\\r\\n \\t<li>His wife, Zareen<\\/li>\\r\\n \\t<li>His two young children<\\/li>\\r\\n \\t<li>His creative life<\\/li>\\r\\n \\t<li>Working with really sweet and lovely people<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n\\r\\n<h3>Top 5 Films<\\/h3>\\r\\n<ul>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0076759\\/\\\">Star Wars<\\/a>\\u00a0(1977)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0082971\\/\\\">Raiders of The Lost Ark<\\/a> (1981)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt0092610\\/\\\">Bad Taste<\\/a> (1987)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt1133989\\/\\\">Medicine for Melancholy<\\/a> (2008)<\\/li>\\r\\n \\t<li><a href=\\\"http:\\/\\/www.imdb.com\\/title\\/tt3062414\\/\\\">Manos sucias<\\/a> (2014)<\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\\r\\n\\u00a0[\\/su_column]\\r\\n\\r\\n\\r\\n<h3>Useful links<\\/h3>\\r\\n<ul>\\r\\n \\t<li><strong>Fund Collisions'\\u00a0<\\/strong>Indiegogo campaign\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2dTsMPp\\\">https:\\/\\/www.indiegogo.com\\/projects\\/collisions<\\/a><\\/li>\\r\\n \\t<li><strong>Some early work<\\/strong>\\r\\n<a href=\\\"http:\\/\\/j.mp\\/2erMXnO\\\">http:\\/\\/www.immersionfilm.com\\r\\n<\\/a><a href=\\\"https:\\/\\/vimeo.com\\/14122244\\\">Store Wars - The Short<\\/a><\\/li>\\r\\n \\t<li>You can<strong> contact Richard <\\/strong>via email\\r\\n<a href=\\\"https:\\/\\/mail.google.com\\/mail\\/?view=cm&fs=1&tf=1&to=richard.levien@gmail.com\\\" target=\\\"_blank\\\">richard.levien@gmail.com<\\/a>\\r\\nor on his site\\u00a0<a href=\\\"http:\\/\\/j.mp\\/2eBPjR7\\\">http:\\/\\/whybotherproductions.com<\\/a><\\/li>\\r\\n<\\/ul>\\r\\n[\\/su_column]\\r\\n[\\/su_row]\",\"meta\":[],\"dimensions\":{\"original\":[],\"resized\":{\"width\":618,\"height\":348}},\"image\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo.jpg\",\"width\":1920,\"height\":1080},\"thumb\":{\"src\":\"http:\\/\\/indiehousesf.com\\/wp-content\\/uploads\\/2016\\/12\\/IndieHOUSE_logo-150x150.jpg\",\"width\":150,\"height\":150}}]}</script>\n\n            \n        </div>\n\t\t\n<h2>Richard Levien Interview</h2>\n<h3>IndieHouse SF Podcast</h3>\n<p>This is the initial video in a series of interviews we will be doing to feature and highlight independent filmmakers from the San Francisco Bay Area and around the world. This video presentation is a little unfinished in our rush to support the now completed fundraising campaign for Richard’s first feature film: COLLISIONS, but we’re sure you’ll enjoy it. Thanks for watching.</p>\n<h3>IndieHouse SF Interview: Richard Levien</h3>\n<p>Richard Levien has been writing, directing and editing films over a decade, and is drawn to making films about issues that he cares about deeply.</p>\n<p>His short <em>Immersion</em>, about a ten-year-old boy from Mexico who speaks no English and struggles to fit in at his new school in the U.S., premiered at Slamdance in 2009. <em>Immersion</em> won the “No Violence” award at the Ann Arbor film festival, and “Best Bay Area” short at the San Francisco International Film Festival (SFIFF).</p>\n<h3>First Thing</h3>\n<p>In prior lives, Richard was a biologist and a rock and roll band’s lead guitarist.</p>\n<h3>Media Minute</h3>\n<p><a href=\"http://j.mp/2dTsMPp\"><img loading=\"lazy\" class=\"alignleft \" src=\"https://c1.iggcdn.com/indiegogo-media-prod-cld/image/upload/c_fill,f_auto,h_240,w_320/v1476684385/oerosdighydvov2gro58.jpg\" alt=\"Collisions Indiegogo campaign\" width=\"125\" height=\"94\" /></a> <strong>Collisions</strong><br />\nHelp Richard finish his film about a 12-year-old girl facing the arrest of her mom by immigration police!</p>\n<a href=\"http://j.mp/2dTsMPp\" class=\"su-button su-button-style-default\" style=\"color:#FFFFFF;background-color:#000000;border-color:#000000;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px\" target=\"_self\"><span style=\"color:#FFFFFF;padding:6px 18px;font-size:14px;line-height:21px;border-color:#4d4d4d;border-radius:0px;-moz-border-radius:0px;-webkit-border-radius:0px;text-shadow:none;-moz-text-shadow:none;-webkit-text-shadow:none\"><i class=\"sui sui-dollar\" style=\"font-size:14px;color:#FFFFFF\"></i> go fund it Now!</span></a>\n</div></div>\n</div>\n<div class=\"su-row\"><div class=\"su-column su-column-size-1-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\"> </div></div>\n<div class=\"su-column su-column-size-1-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\">\n<h3>Top 5 Things</h3>\n<ul>\n<li>His wife, Zareen</li>\n<li>His two young children</li>\n<li>His creative life</li>\n<li>Working with really sweet and lovely people</li>\n</ul>\n</div></div>\n<div class=\"su-column su-column-size-1-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\">\n<h3>Top 5 Films</h3>\n<ul>\n<li><a href=\"http://www.imdb.com/title/tt0076759/\">Star Wars</a> (1977)</li>\n<li><a href=\"http://www.imdb.com/title/tt0082971/\">Raiders of The Lost Ark</a> (1981)</li>\n<li><a href=\"http://www.imdb.com/title/tt0092610/\">Bad Taste</a> (1987)</li>\n<li><a href=\"http://www.imdb.com/title/tt1133989/\">Medicine for Melancholy</a> (2008)</li>\n<li><a href=\"http://www.imdb.com/title/tt3062414/\">Manos sucias</a> (2014)</li>\n</ul>\n</div></div>\n</div>\n<div class=\"su-row\"><div class=\"su-column su-column-size-1-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\"> </div></div>\n<div class=\"su-column su-column-size-3-4\"><div class=\"su-column-inner su-u-clearfix su-u-trim\">\n<h3>Useful links</h3>\n<ul>\n<li><strong>Fund Collisions’ </strong>Indiegogo campaign<br />\n<a href=\"http://j.mp/2dTsMPp\">https://www.indiegogo.com/projects/collisions</a></li>\n<li><strong>Some early work</strong><br />\n<a href=\"http://j.mp/2erMXnO\">http://www.immersionfilm.com<br />\n</a><a href=\"https://vimeo.com/14122244\">Store Wars – The Short</a></li>\n<li>You can<strong> contact Richard </strong>via email<br />\n<a href=\"https://mail.google.com/mail/?view=cm&fs=1&tf=1&to=richard.levien@gmail.com\" target=\"_blank\">richard.levien@gmail.com</a><br />\nor on his site <a href=\"http://j.mp/2eBPjR7\">http://whybotherproductions.com</a></li>\n</ul>\n</div></div>\n</div>",
          "description_highlighted":
              "...Top 5 Things\n\n\n\nHis wife, Zareen\n\nHis two young children\n\nHis creative life\n\nWorking with really sweet and lovely people\n\n\n\n\n\n\nTop 5 Films\n\n\n\n<span class=\"ln-search-highlight\">Star</span> <span class=\"ln-search-highlight\">Wars</span> (1977)\n\nRaiders of The Lost Ark (1981)\n\nBad Taste...",
          "transcripts_highlighted": []
        }
      ];

      return results.map((json) => PodcastModel.fromJson(json)).toList();
    });
  }

  Future<void> downloadAudio(
    String url,
    String filename, {
    ProgressCallback? onReceiveProgress,
  }) async {
    // 获取用户存储常见数据位置，如：图片/pdf/word/用户数据/数据库/json/下载文件
    final appStoraage = await getApplicationDocumentsDirectory();
    final sharedPreferences = await SharedPreferences.getInstance();
    final path = '${appStoraage.path}/$filename';

    // 检查网络，下载文件到path目录
    if (await InternetConnectionChecker.instance.hasConnection) {
      await dio.download(url, path, onReceiveProgress: onReceiveProgress);
      // 等待下载完成后，存储文件存放路径
      await sharedPreferences.setString('path', path);
    }
  }
}
