// State
class SumState {
  final int sum;
  SumState({required this.sum});

  factory SumState.initial() => SumState(sum: 0);
}

// Action
class CalculateSumAction {
  final int a;
  final int b;
  CalculateSumAction(this.a, this.b);
}

// Reducer
SumState sumReducer(SumState state, dynamic action) {
  if (action is CalculateSumAction) {
    return SumState(sum: action.a + action.b);
  }
  return state;
}
