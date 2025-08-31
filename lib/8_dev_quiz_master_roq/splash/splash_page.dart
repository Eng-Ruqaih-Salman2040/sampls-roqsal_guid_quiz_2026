
import 'package:flutter/material.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/core/core.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/home/home_page.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2)).then((_) {
      if (mounted) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage())
        );
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    // Future.delayed(Duration(seconds: 2)).then((_) => {
    //   Navigator.pushReplacement(context, MaterialPageRoute(
    //     builder: (context) => HomePage()
    //   ))
    // });


    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppGradients.linear,
        ),
        child: Center(
          child: Image.asset(
            AppImages.logo,
          ),
        ),
      ),
    );
  }
}