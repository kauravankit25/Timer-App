import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/timer/presentation/bloc/timer_bloc.dart';
import 'features/timer/presentation/bloc/timer_event.dart';
import 'features/timer/presentation/bloc/timer_state.dart';
import 'features/timer/presentation/screens/timer_list_screen.dart';
import 'features/timer/presentation/screens/create_timer_screen.dart';
import 'features/task/presentation/screens/task_details_screen.dart';
import 'core/theme/app_theme.dart';
import 'core/data/seed_data.dart';

void main() {
  runApp(const TimerApp());
}

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc()..add(LoadTimers()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Timer App',
        theme: AppTheme.lightTheme,
        initialRoute: '/timers',
        routes: {
          '/timers': (context) => const TimerListScreen(),
          '/create': (context) => const CreateTimerScreen(),
          '/task': (context) => const TaskDetailsScreen(),
        },
      ),
    );
  }
}