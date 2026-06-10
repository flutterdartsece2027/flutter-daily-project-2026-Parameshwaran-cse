import 'package:flutter_riverpod/flutter_riverpod.dart';

// StateNotifier to handle the sum logic
class SumNotifier extends StateNotifier<int> {
  SumNotifier() : super(0);

  void calculateSum(int a, int b) {
    state = a + b;
  }
}

// Provider for the SumNotifier
final sumProvider = StateNotifierProvider<SumNotifier, int>((ref) {
  return SumNotifier();
});
