import 'package:flutter_bloc/flutter_bloc.dart';
import 'weekly_event.dart';
import 'weekly_state.dart';

class WeeklyBloc extends Bloc<WeeklyEvent, WeeklyState> {
  WeeklyBloc()
    : super(WeeklyState(trainers: [], activities: [], students: [])) {
    // Adding logic
    on<AddTrainer>(
      (event, emit) => emit(
        WeeklyState(
          trainers: List.from(state.trainers)..add(event.name),
          activities: state.activities,
          students: state.students,
        ),
      ),
    );
    on<AddActivity>(
      (event, emit) => emit(
        WeeklyState(
          trainers: state.trainers,
          activities: List.from(state.activities)..add(event.title),
          students: state.students,
        ),
      ),
    );
    on<AddStudent>(
      (event, emit) => emit(
        WeeklyState(
          trainers: state.trainers,
          activities: state.activities,
          students: List.from(state.students)..add(event.name),
        ),
      ),
    );

    // DELETE LOGIC
    on<DeleteTrainer>(
      (event, emit) => emit(
        WeeklyState(
          trainers: List.from(state.trainers)..removeAt(event.index),
          activities: state.activities,
          students: state.students,
        ),
      ),
    );
    on<DeleteActivity>(
      (event, emit) => emit(
        WeeklyState(
          trainers: state.trainers,
          activities: List.from(state.activities)..removeAt(event.index),
          students: state.students,
        ),
      ),
    );
    on<DeleteStudent>(
      (event, emit) => emit(
        WeeklyState(
          trainers: state.trainers,
          activities: state.activities,
          students: List.from(state.students)..removeAt(event.index),
        ),
      ),
    );
  }
}
