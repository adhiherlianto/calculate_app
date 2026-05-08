import 'package:bloc/bloc.dart';
import 'calculation_state.dart';

class CalculationCubit extends Cubit<CalculationState> {
  CalculationCubit() : super(CalculationInitial());

  void calculateDifference(String input) {
    if (input.isEmpty) {
      emit(CalculationError("Please enter a valid number"));
      return;
    }

    try {
      final int originalNumber = int.parse(input);
      final String reversedString = input.split('').reversed.join('');
      final int reversedNumber = int.parse(reversedString);
      
      final int result = (originalNumber - reversedNumber).abs();
      
      emit(CalculationSuccess(result));
    } catch (e) {
      emit(CalculationError("Invalid input format"));
    }
  }

  void reset() {
    emit(CalculationInitial());
  }
}
