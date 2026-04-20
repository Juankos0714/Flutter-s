import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  Future<void> logOnboardingStart({required String source}) async {
    await _analytics.logEvent(
      name: 'onboarding_start',
      parameters: {'source': source},
    );
  }

  Future<void> logOnboardingComplete({required int durationSeconds}) async {
    await _analytics.logEvent(
      name: 'onboarding_complete',
      parameters: {'duration_seconds': durationSeconds},
    );
  }

  Future<void> logExpenseAdded({
    required String category,
    required double amount,
    required bool isRecurring,
  }) async {
    await _analytics.logEvent(
      name: 'expense_added',
      parameters: {
        'category': category,
        'amount': amount,
        'is_recurring': isRecurring.toString(),
      },
    );
  }

  Future<void> logInsightViewed({
    required String ruleId,
    required double relevanceScore,
  }) async {
    await _analytics.logEvent(
      name: 'insight_viewed',
      parameters: {
        'rule_id': ruleId,
        'relevance_score': relevanceScore,
      },
    );
  }

  Future<void> logABTestExposure({
    required String experimentId,
    required String variant,
  }) async {
    await _analytics.logEvent(
      name: 'ab_test_exposure',
      parameters: {
        'experiment_id': experimentId,
        'variant': variant,
      },
    );
  }
}

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return AnalyticsService();
});
