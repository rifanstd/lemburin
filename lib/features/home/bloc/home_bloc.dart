import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:drift/drift.dart';
import 'package:lemburin/core/databases/app_database.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AppDatabase _database;

  HomeBloc(this._database) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<SaveShiftData>(_onSaveShiftData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final logs = await _database.getLogsForMonth(event.focusedMonth);

      const hourlyRate = 20000.0;

      double totalOvertime = 0;
      double totalSalary = 0;

      for (var item in logs) {
        totalOvertime += item.log.overtimeDuration;
        totalSalary += (item.log.overtimeDuration * hourlyRate);
      }

      emit(
        HomeLoaded(
          logs: logs,
          totalEstimatedSalary: totalSalary,
          totalOvertimeHours: totalOvertime,
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onSaveShiftData(
    SaveShiftData event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await _database.saveWorkLog(
        WorkLogsCompanion(
          date: Value(event.date),
          shiftTypeId: Value(event.shiftTypeId),
          overtimeDuration: Value(event.overtimeDuration),
          notes: Value(event.notes),
        ),
      );

      add(LoadHomeData(event.date));
    } catch (e) {
      emit(HomeError("Gagal menyimpan data: $e"));
    }
  }
}
