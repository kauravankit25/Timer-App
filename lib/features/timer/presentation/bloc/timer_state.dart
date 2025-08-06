import '../../domain/entities/timer_entity.dart';

abstract class TimerState {}

class TimerInitial extends TimerState {}

class TimerLoaded extends TimerState {
  final List<TimerEntity> timers;
  TimerLoaded(this.timers);
}