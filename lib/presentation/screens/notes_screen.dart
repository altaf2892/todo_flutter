
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:go_router/go_router.dart';
import 'package:todo/app/routes.dart';
import 'package:todo/data/models/note.dart';
import 'package:todo/presentation/bloc/notes_bloc.dart';
import 'package:todo/presentation/utils/colors.dart';
import 'package:todo/presentation/utils/strings.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => ZoomDrawer.of(context)!.toggle(),
        ),
      ),
      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotesLoaded) {
            if (state.notes.isEmpty) {
              return const Center(child: Text(AppStrings.noNotes));
            }
            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                final note = state.notes[index];
                return Dismissible(
                  key: Key(note.key.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: AppColors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20.0),
                    child: const Icon(Icons.delete, color: AppColors.white),
                  ),
                  confirmDismiss: (direction) async {
                    return await showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text(AppStrings.confirmDelete),
                          content: const Text(AppStrings.deleteConfirmation),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text(AppStrings.cancel),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text(AppStrings.delete),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  onDismissed: (direction) {
                    context.read<NotesBloc>().add(DeleteNoteEvent(note.key));
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: ListTile(
                      title: Text(note.title),
                      subtitle: Text(note.description),
                      onTap: () => context.go(Routes.addEditNotePath, extra: note),
                    ),
                  ),
                );
              },
            );
          } else if (state is NotesError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text(AppStrings.noNotes));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(Routes.addEditNotePath),
        child: const Icon(Icons.add),
      ),
    );
  }
}
