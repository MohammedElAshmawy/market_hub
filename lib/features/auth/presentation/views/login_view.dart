import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/core/services/service_locator.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';
import 'package:market_hub/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:market_hub/features/auth/presentation/views/widgets/login_view_body.dart';
import 'package:market_hub/features/home/presentation/views/home_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  static const routeName = "loginView";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(getIt<AuthRepo>()),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
          if (state is LoginSuccessState) {
            Navigator.pushNamed(context, HomeView.routeName);
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state is LoginLoadingState,
            child: LoginViewBody(),
          );
        },
      ),
    );
  }
}
