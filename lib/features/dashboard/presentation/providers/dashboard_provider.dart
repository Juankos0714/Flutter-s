import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_client.dart';

class DashboardData {
  final double totalSpent;
  final Map<String, double> byCategory;

  DashboardData({required this.totalSpent, required this.byCategory});

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalSpent: (json['total'] as num).toDouble(),
      byCategory: Map<String, double>.from(
        (json['by_category'] as Map).map((k, v) => MapEntry(k.toString(), (v as num).toDouble())),
      ),
    );
  }
}

final dashboardDataProvider = FutureProvider<DashboardData>((ref) async {
  final networkClient = ref.watch(networkClientProvider);
  final response = await networkClient.get('/summary');
  return DashboardData.fromJson(response.data);
});
