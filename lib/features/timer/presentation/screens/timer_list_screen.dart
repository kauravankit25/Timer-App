import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/timer_bloc.dart';
import '../bloc/timer_state.dart';
import '../bloc/timer_event.dart';

class TimerListScreen extends StatelessWidget {
  const TimerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timers')),
      body: BlocBuilder<TimerBloc, TimerState>(
        builder: (context, state) {
          if (state is TimerLoaded) {
            if (state.timers.isEmpty) {
              return const Center(child: Text('No timers found.'));
            }
            return ListView.builder(
              itemCount: state.timers.length,
              itemBuilder: (context, index) {
                final timer = state.timers[index];
                return ListTile(
                  title: Text(timer.name),
                  subtitle: Text('${timer.project} • ${timer.duration.inMinutes} min'),
                  trailing: Icon(
                    timer.isRunning ? Icons.pause_circle : Icons.play_circle,
                    color: timer.isRunning ? Colors.green : Colors.grey,
                  ),
                  onTap: () {
                    // TODO: Navigate to timer details or start/pause
                  },
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}