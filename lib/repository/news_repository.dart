

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news/models/news_channel_headlines_model.dart';


class NewsRepository {

  Future<NewsChannelsHeadlinesModel> fetchNewChannelHeadlinesApi(String channelName)async{

    String url = "https://newsapi.org/v2/top-headlines?sources=bbc-news&apiKey=aac14a55fb774cdca05c638721ff5474" ;

    print(url);
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) {
      print(response.body);
    }
    if(response.statusCode == 200){
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error');
  }

}