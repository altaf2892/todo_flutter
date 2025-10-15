
part of 'dashboard_bloc.dart';

@immutable
abstract class DashboardEvent {}

class ChangePage extends DashboardEvent {
  final Widget page;

  ChangePage(this.page);
}
