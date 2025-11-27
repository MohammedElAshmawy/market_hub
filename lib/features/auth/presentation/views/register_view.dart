import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/core/services/service_locator.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';
import 'package:market_hub/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:market_hub/features/auth/presentation/views/widgets/register_view_body.dart';
import 'package:market_hub/features/home/presentation/views/home_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  static const routeName = "RegisterView";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(getIt<AuthRepo>()),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
          if(state is RegisterSuccessState){
            Navigator.pushReplacementNamed(context, HomeView.routeName);
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state is RegisterLoadingState ? true : false,
            child: RegisterViewBody(),
          );
        },
      ),
    );
  }
}
