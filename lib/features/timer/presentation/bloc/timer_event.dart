abstract class TimerEvent {}

class LoadTimers extends TimerEvent {}

class StartTimer extends TimerEvent {
  final String timerId;
  StartTimer(this.timerId);
}

class PauseTimer extends TimerEvent {
  final String timerId;
  PauseTimer(this.timerId);
}