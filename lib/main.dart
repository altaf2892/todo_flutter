
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sizer/sizer.dart';
import 'package:todo/app/app_router.dart';
import 'package:todo/data/datasources/note_local_data_source.dart';
import 'package:todo/data/models/note.dart';
import 'package:todo/data/repositories/note_repository_impl.dart';
import 'package:todo/domain/usecases/note_usecases.dart';
import 'package:todo/presentation/bloc/dashboard_bloc.dart';
import 'package:todo/presentation/bloc/notes_bloc.dart';
import 'package:todo/presentation/utils/colors.dart';
import 'package:todo/presentation/utils/strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  await Hive.openBox<Note>(AppStrings.notesBox);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DashboardBloc(),
        ),
        BlocProvider(
          create: (context) => NotesBloc(
            getNotes: GetNotes(NoteRepositoryImpl(NoteLocalDataSourceImpl(Hive.box<Note>(AppStrings.notesBox)))),
            addNote: AddNote(NoteRepositoryImpl(NoteLocalDataSourceImpl(Hive.box<Note>(AppStrings.notesBox)))),
            updateNote: UpdateNote(NoteRepositoryImpl(NoteLocalDataSourceImpl(Hive.box<Note>(AppStrings.notesBox)))),
            deleteNote: DeleteNote(NoteRepositoryImpl(NoteLocalDataSourceImpl(Hive.box<Note>(AppStrings.notesBox)))),
          )..add(LoadNotes()),
        ),
      ],
      child: Sizer(
        builder: (context, orientation, deviceType) {
          return MaterialApp.router(
            title: AppStrings.appName,
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: AppColors.primary,
              visualDensity: VisualDensity.adaptivePlatformDensity,
            ),
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
