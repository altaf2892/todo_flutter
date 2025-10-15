
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:sizer/sizer.dart';
import 'package:todo/presentation/bloc/dashboard_bloc.dart';
import 'package:todo/presentation/screens/menu_screen.dart';
import 'package:todo/presentation/utils/colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerController = ZoomDrawerController();
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        Widget currentPage = const SizedBox.shrink();
        if (state is DashboardInitial) {
          currentPage = state.page;
        }
        return ZoomDrawer(
          controller: drawerController,
          menuScreen: MenuScreen(onPageChanged: (page) {
            context.read<DashboardBloc>().add(ChangePage(page));
            drawerController.close!();
          }),
          mainScreen: currentPage,
          showShadow: true,
          angle: 0.0,
          menuBackgroundColor: AppColors.lightGrey,
          slideWidth: 65.w,
          openCurve: Curves.fastOutSlowIn,
          closeCurve: Curves.bounceIn,
        );
      },
    );
  }
}
