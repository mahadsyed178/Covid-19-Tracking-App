import 'dart:math' as math;
// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';

import 'package:covid_tracker_app/View/world_state/world_states.dart';
import 'package:flutter/material.dart';
import 'dart:async';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 3),
      vsync: this)..repeat();

  @override


  void dispose(){
    super.dispose();
    _controller.dispose();
  }
  void initState() {
    super.initState();
    Timer(const Duration (seconds: 5),() => Navigator.push(context, MaterialPageRoute(builder : (context)=> WorldStatesScreen()))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
AnimatedBuilder(
    animation: _controller,
    child: Container(
      height: 200,
      width: 240,
      child: const Center(
        child: Image(image: AssetImage('assets/images/download (1).png')),

      ),
    ),
    builder:(BuildContext context , Widget? child){
      return Transform.rotate(angle: _controller.value*2.0* math.pi,
        child:child ,
      );
    }),
                SizedBox(height: MediaQuery.of(context).size.height* .08,),
                Align(
                    child: Text(
                      "Covid-19 Tracking app"
                      ,style: TextStyle(
                        fontWeight: FontWeight.bold,fontSize: 24),)),
              ],
            )
        ));
  }
}
