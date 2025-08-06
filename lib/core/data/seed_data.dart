import '../../features/task/domain/entities/task_entity.dart';
import '../../features/timer/domain/entities/timer_entity.dart';

class InMemoryDatabase {
  static List<TimerEntity> getTimers() {
    return [
      TimerEntity(
        id: 't1',
        name: 'Design Meeting',
        duration: Duration(minutes: 45),
        project: 'Odoo',
        isRunning: false,
      ),
      TimerEntity(
        id: 't2',
        name: 'Code Review',
        duration: Duration(minutes: 30),
        project: 'Internal Tools',
        isRunning: false,
      ),
    ];
  }

  static List<TaskEntity> getTasks() {
    return [
      TaskEntity(
        id: 'tsk1',
        title: 'Fix Login Bug',
        description: 'Users cannot log in on mobile.',
        timerId: 't1',
      ),
      TaskEntity(
        id: 'tsk2',
        title: 'Refactor API Module',
        description: 'Separate concerns and cleanup.',
        timerId: 't2',
      ),
    ];
  }
}
