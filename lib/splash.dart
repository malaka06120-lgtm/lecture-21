import 'package:flutter/material.dart';
import 'package:news_app/homescreen.dart';
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
late AnimationController topTextController;
  late AnimationController bottomTextController;

  late Animation<Offset> topTextAnimation;
  late Animation<Offset> bottomTextAnimation;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    animation();
    animationText();
    gotoHome();
  }

animation(){
  topTextController = AnimationController(vsync: this,
  duration:Duration(seconds: 4),
  );
  topTextAnimation = Tween<Offset>(
    begin:Offset(0,5),
    end: Offset(0, 1),
  ).animate(topTextController);
  topTextController.forward();
  
}

animationText(){
  bottomTextController = AnimationController(vsync: this,
  duration:Duration(seconds: 4),
  );
  bottomTextAnimation = Tween<Offset>(
    begin:Offset(0,-5),
    end: Offset(0, -1),
  ).animate(bottomTextController);
  bottomTextController.forward();
  
}
gotoHome(){
  Future.delayed(Duration(seconds: 5),(){
    Navigator.pushReplacementNamed(context, "Home Screen");
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: SlideTransition(
          position: topTextAnimation,
            child: Text("Welcome",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),))),
            Center(child: SlideTransition(
          position: bottomTextAnimation,
            child: Text("Hello",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),))),
        ],
      ),
    );
  }
}