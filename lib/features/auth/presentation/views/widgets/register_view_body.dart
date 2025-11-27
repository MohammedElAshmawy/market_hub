import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/core/widgets/custom_button.dart';
import 'package:market_hub/core/widgets/custom_text_form_field.dart';
import 'package:market_hub/features/auth/data/models/register_request_model.dart';
import 'package:market_hub/features/auth/presentation/cubits/register_cubit/register_cubit.dart';

import '../../../../../core/widgets/custom_appbar.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late String name, email, password, passwordConfirmation, address, phone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(title: 'Register '),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                SizedBox(height: 22),
                CustomTextFormField(
                  onSaved: (value) {
                    name = value!;
                  },
                  hintText: "Name",
                  textInputType: TextInputType.text,
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  onSaved: (value) {
                    email = value!;
                  },
                  hintText: "Email",
                  textInputType: TextInputType.text,
                ),
                SizedBox(height: 22),
                CustomTextFormFieldForPassword(
                  suffixIcon: Icon(Icons.remove_red_eye_outlined),
                  onSaved: (value) {
                    password = value!;
                  },
                  hintText: "Password",
                  textInputType: TextInputType.visiblePassword,
                ),
                SizedBox(height: 22),
                CustomTextFormFieldForPassword(
                  suffixIcon: Icon(Icons.remove_red_eye_outlined),
                  onSaved: (value) {
                    passwordConfirmation = value!;
                  },
                  hintText: "Password Confirmation",
                  textInputType: TextInputType.visiblePassword,
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  onSaved: (value) {
                    address = value!;
                  },
                  hintText: "address",
                  textInputType: TextInputType.text,
                ),
                SizedBox(height: 22),
                CustomTextFormField(
                  onSaved: (value) {
                    phone = value!;
                  },
                  hintText: "phone",
                  textInputType: TextInputType.phone,
                ),
                SizedBox(height: 35),
                CustomButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      context.read<RegisterCubit>().register(
                        RegisterRequestModel(
                          name: name,
                          email: email,
                          password: password,
                          passwordConfirmation: passwordConfirmation,
                          address: address,
                          phone: phone,
                        ),
                      );
                    }
                  },
                  text: "Register",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
