import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ExpenseFormVariant { control, positiveNudge }

final abTestProvider = Provider<ExpenseFormVariant>((ref) {
  // In a real app, we would fetch from Firebase Remote Config
  // final remoteConfig = FirebaseRemoteConfig.instance;
  // final variant = remoteConfig.getString('expense_form_variant');
  
  // For demonstration, we'll simulate a variant selection
  // return variant == 'positive_nudge' ? ExpenseFormVariant.positiveNudge : ExpenseFormVariant.control;
  
  return ExpenseFormVariant.positiveNudge; // Simulating the 'test' variant
});
