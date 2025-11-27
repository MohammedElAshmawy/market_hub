import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/core/services/service_locator.dart';
import 'package:market_hub/features/settings/domain/repo/setting_repo.dart';
import 'package:market_hub/features/settings/presentation/cubit/logout_cubit.dart';
import 'package:market_hub/features/settings/presentation/views/widgets/setting_view_body.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  static const routeName = "settingView";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>LogoutCubit(getIt<SettingRepo>()),
      child: BlocConsumer<LogoutCubit, LogoutState>(
        listener: (context, state) {
          if(state is LogoutSuccessState){
            //Navigator.pushNamed(context, RegisterView.routeName);
          }
          if (state is LogoutErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
              inAsyncCall: state is LogoutLoadingState,
              child: SettingViewBody());
        },
      ),
    );
  }
}
