import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:market_hub/core/utils/colors.dart';
import 'package:market_hub/core/utils/text_Styles.dart';
import 'package:market_hub/features/auth/presentation/views/login_view.dart';
import 'package:flutter/material.dart';

class OnBoardingViewBody extends StatelessWidget {
  const OnBoardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.sizeOf(context).width;
    var height=MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: OnBoardingSlider(
        indicatorPosition: 25,
        indicatorAbove: true,
        pageBackgroundColor: Colors.white,
        onFinish: (){
          Navigator.pushReplacementNamed(context, LoginView.routeName);
        },
        headerBackgroundColor: Colors.red,
        controllerColor: Colors.black,
        finishButtonText: 'Login',
        finishButtonStyle: FinishButtonStyle(
          hoverColor: Colors.white10,
          elevation: 2,
          backgroundColor: AppColors.black,
        ),
        skipTextButton: Text('Skip'),
        trailing: Text('Login'),
        background: [
          ClipRRect(
            borderRadius: BorderRadiusDirectional.circular(25),
            child: SizedBox(
              width: width,
              height: height/1.5,
              child: Image.asset('assets/images/onBoard1.jpg',
                  fit: BoxFit.fill
              ),
            ),
          ),
          SizedBox(
            width: width,
            height: height/1.5,
            child: Image.asset('assets/images/onBoard2.jpg',
                fit: BoxFit.fill
            ),
          ),
          SizedBox(
            width: width,
            height: height/1.5,
            child: Image.asset('assets/images/onBoard3.jpg',
                fit: BoxFit.fill
            ),
          ),
        ],
        totalPage: 3,
        speed: 1.8,
        pageBodies: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: height-250,
                  ),
                  Column(
                    children: [
                      Text('Welcome in market hub',
                      style: TextStyles.bold19.copyWith(
                          color: AppColors.secondaryColor
                      ),
                      ),
                      Text('I hope you are in good health',
                        style: TextStyles.semiBold13.copyWith(
                          color: AppColors.greyColor
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: height-250,
                  ),
                  Text('browse for more products !',
                  style: TextStyles.semiBold16.copyWith(
                    color: AppColors.secondaryColor
                  ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 480,
                  ),
                  Text('Sign up to gain a lot of offers',
                  style: TextStyles.semiBold16.copyWith(
                      color: AppColors.secondaryColor
                  ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}