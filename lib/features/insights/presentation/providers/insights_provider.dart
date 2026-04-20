import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_client.dart';

class Recommendation {
  final String title;
  final String message;
  final String action;

  Recommendation({required this.title, required this.message, required this.action});

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      title: json['title'],
      message: json['message'],
      action: json['action'],
    );
  }
}

final insightsProvider = FutureProvider<List<Recommendation>>((ref) async {
  final networkClient = ref.watch(networkClientProvider);
  final response = await networkClient.get('/insights', queryParameters: {'user_id': '123'});
  
  final List data = response.data;
  return data.map((json) => Recommendation.fromJson(json)).toList();
});
