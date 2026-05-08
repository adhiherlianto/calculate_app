abstract class CalculationState {}

class CalculationInitial extends CalculationState {}

class CalculationSuccess extends CalculationState {
  final int result;
  CalculationSuccess(this.result);
}

class CalculationError extends CalculationState {
  final String message;
  CalculationError(this.message);
}
