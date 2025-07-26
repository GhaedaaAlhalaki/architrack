import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin{
  AnimationController? animationController;
  Animation<double>? fadingAnimation;

  @override
  void initState(){
    super.initState(); 
    animationController =
    AnimationController(vsync: this, duration: Duration(milliseconds: 60));
    fadingAnimation =
    Tween<double>(begin: .2, end: 1).animate(animationController!);

    animationController?.repeat(reverse: true);

  // goToNextView();
  }
  

@override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
   decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
   Color(0xFFFFF8E1), 
   // Color(0xFFFFECB3), 
  Color(0xFFFFE082), 
  Color(0xFFFFCA28), 
//  Color(0xFFFFC107), 
  Color(0xFFFFB300), 
      

      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
      
        child: Container(
          width: 400,
          
          child: Column(  
         
          children: [   
             SizedBox(height:130),
            CircleAvatar(
               radius: 140,
               backgroundImage:AssetImage('assets/img.jpg'),
             ),
          SizedBox(height:25 ),
            FadeTransition (
              opacity: fadingAnimation!,
              child: Text("Welcome ",
                  textAlign: TextAlign.center,
                          style: TextStyle(
                  fontSize: 45,
                 // color: Color.fromARGB(255, 255, 199, 59),
                  fontWeight: FontWeight.bold,
                  color: Color(0xffffffff)
                  ),
                  ),
                  
            ),           Spacer(flex: 1,),
               
          ],
                ),
        ),
    );
  }
}
// void goToNextView(){
//   Future.delayed(Duration(seconds: 3),(){
//     Get.to(()=>OnboardScreen(),transition:Transition.fade);
//   });
// }