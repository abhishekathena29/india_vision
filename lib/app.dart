import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'features/documents/data/repositories/documents_repository.dart';
import 'features/documents/data/sources/documents_remote_source.dart';
import 'features/documents/providers/documents_provider.dart';
import 'features/home/data/repositories/home_repository.dart';
import 'features/home/data/sources/home_remote_source.dart';
import 'features/home/providers/home_provider.dart';
import 'features/schemes/data/repositories/schemes_repository.dart';
import 'features/schemes/data/sources/schemes_remote_source.dart';
import 'features/schemes/providers/schemes_list_provider.dart';
import 'features/shell/presentation/main_shell_screen.dart';
import 'features/shell/providers/nav_provider.dart';
import 'features/skill_development/data/repositories/training_repository.dart';
import 'features/skill_development/data/sources/training_remote_source.dart';
import 'features/skill_development/providers/courses_provider.dart';
import 'features/support_room/data/repositories/support_repository.dart';
import 'features/support_room/data/sources/support_remote_source.dart';
import 'features/support_room/providers/support_room_provider.dart';

/// Root widget. Builds the dependency graph (sources → repositories →
/// providers) and the [MaterialApp].
class IndiaVisionApp extends StatelessWidget {
  const IndiaVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Repositories (single instances, shared across providers).
    final schemesRepo = SchemesRepositoryImpl(SchemesRemoteSource());
    final homeRepo = HomeRepositoryImpl(HomeRemoteSource());
    final trainingRepo = TrainingRepositoryImpl(TrainingRemoteSource());
    final supportRepo = SupportRepositoryImpl(SupportRemoteSource());
    final documentsRepo = DocumentsRepositoryImpl(DocumentsRemoteSource());

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavProvider()),

        // Repositories exposed so scoped (detail) providers can read them.
        Provider<SchemesRepository>.value(value: schemesRepo),

        // Feature providers.
        ChangeNotifierProvider(
            create: (_) => HomeProvider(homeRepo, schemesRepo)..load()),
        ChangeNotifierProvider(
            create: (_) => SchemesListProvider(schemesRepo)),
        ChangeNotifierProvider(
            create: (_) => CoursesProvider(trainingRepo)),
        ChangeNotifierProvider(
            create: (_) => SupportRoomProvider(supportRepo)),
        ChangeNotifierProvider(
            create: (_) => DocumentsProvider(documentsRepo)),
      ],
      child: MaterialApp(
        title: 'India Vision',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShellScreen(),
      ),
    );
  }
}
