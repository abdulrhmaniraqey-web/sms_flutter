import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../providers/daily_schedule_provider.dart';
import '../../widgets/schedule/daily_schedule_header.dart';
import '../../widgets/schedule/daily_schedule_loading.dart';
import '../../widgets/schedule/empty_schedule.dart';
import '../../widgets/schedule/schedule_error.dart';
import '../../widgets/schedule/session_card.dart';
import '../main_screen.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ScheduleProvider>().loadSchedule();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScheduleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Schedule"),
        centerTitle: true,
          // leading: IconButton(onPressed: (){
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //       builder: (context) => const MainScreen(),
          //     ),
          //   );
          // }, icon:Icon(Icons.arrow_back_ios),color: Colors.black,)
      ),
      body: RefreshIndicator(
        onRefresh: provider.refresh,
        child: Builder(
          builder: (_) {
            if (provider.isLoading) {
              return const ScheduleLoading();
            }

            if (provider.errorMessage != null) {
              return ScheduleError(
                message: provider.errorMessage!,
                onRetry: provider.refresh,
              );
            }

            if (provider.schedule.isEmpty) {
              return const EmptySchedule();
            }

            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ScheduleHeader(),

                  const SizedBox(height: 24),

                  Text(
                    "Today's Schedule",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),

                  const SizedBox(height: 16),

                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.schedule.length,
                    separatorBuilder: (_, _) =>
                    const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final session = provider.schedule[index];

                      return SessionCard(
                        session: session,
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}