part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
}

class LoadHomeData extends HomeEvent {
  final DateTime focusedMonth;
  const LoadHomeData(this.focusedMonth);

  @override
  List<Object?> get props => [focusedMonth];
}

class SaveShiftData extends HomeEvent {
  final DateTime date;
  final int shiftTypeId;
  final double overtimeDuration;
  final String? notes;

  const SaveShiftData({
    required this.date,
    required this.shiftTypeId,
    required this.overtimeDuration,
    this.notes,
  });

  @override
  List<Object?> get props => [date, shiftTypeId, overtimeDuration, notes];
}
