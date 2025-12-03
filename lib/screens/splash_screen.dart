
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/splash_provider.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';

class SplashScreen extends StatelessWidget {
  static const String route = "/";

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
     SizeConfig().init(context);
    return ChangeNotifierProvider<SplashProvider>(
      create: (BuildContext context) {
        return SplashProvider(context);
      },
      child: Consumer<SplashProvider>(
        builder: (context, provider, _) {
          
          return Scaffold(
            
            body: Stack(
              children: [
                Center(
                  child: Container()
                  // SvgPicture.asset(
                  //   CattleImagePath.splashLogo,
                  //   height: height / 4,
                  //   width: height / 4,
                  // )
                  //     .animate(onPlay: (controller) => controller.repeat())
                  //     .fadeIn(duration: 400.ms, curve: Curves.easeIn)
                  //     .scale(duration: 500.ms, begin: const Offset(1, 1), end: const Offset(0.9, 0.9))
                  //     .then(delay: 2000.ms)
                  //     .fadeOut(curve: Curves.easeOut),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
