import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_Styles.dart';

AppBar customAppbar({context,required String title,Icon? suffixIcon}) {
  return AppBar(
    backgroundColor: AppColors.whiteColor,
    title: Text(title,
    style: TextStyles.bold19.copyWith(
      color: Colors.black
    ),
    ),
    centerTitle: true,
    leading: GestureDetector(
        onTap: (){
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back_ios_new_outlined, size: 24)),
  );
}
