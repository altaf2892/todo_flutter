
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/presentation/screens/notes_screen.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial(const NotesScreen())) {
    on<ChangePage>((event, emit) {
      emit(DashboardInitial(event.page));
    });
  }
}
