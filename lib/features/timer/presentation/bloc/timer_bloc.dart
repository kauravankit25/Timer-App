import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/timer_entity.dart';
import '../../../../core/data/seed_data.dart';
import 'timer_event.dart';
import 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc() : super(TimerInitial()) {
    on<LoadTimers>((event, emit) {
      emit(TimerLoaded(List.from(InMemoryDatabase.getTimers())));
    });

    on<StartTimer>((event, emit) {
      if (state is TimerLoaded) {
        final current = (state as TimerLoaded).timers;
        final updated = current.map((t) {
          if (t.id == event.timerId) {
            return TimerEntity(
              id: t.id,
              name: t.name,
              duration: t.duration,
              isRunning: true,
              project: t.project, 
            );
          }
          return t;
        }).toList();
        emit(TimerLoaded(updated));
      }
    });

    on<PauseTimer>((event, emit) {
      if (state is TimerLoaded) {
        final current = (state as TimerLoaded).timers;
        final updated = current.map((t) {
          if (t.id == event.timerId) {
            return TimerEntity(
              id: t.id,
              name: t.name,
              duration: t.duration,
              isRunning: false,
              project: t.project, 
            );
          }
          return t;
        }).toList();
        emit(TimerLoaded(updated));
      }
    });
  }
}