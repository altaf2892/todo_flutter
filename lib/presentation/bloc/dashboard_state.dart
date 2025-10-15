
part of 'dashboard_bloc.dart';

@immutable
abstract class DashboardState {}

class DashboardInitial extends DashboardState {
  final Widget page;

  DashboardInitial(this.page);
}
