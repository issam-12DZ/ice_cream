import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimationService {
  // Charger une animation Lottie
  Widget loadLottieAnimation(
      String path, {
        double? width,
        double? height,
        bool repeat = true,
        BoxFit fit = BoxFit.contain,
      }) {
    return Lottie.asset(
      'assets/lottie/$path',
      width: width,
      height: height,
      fit: fit,
      repeat: repeat,
    );
  }

  // Animations prédéfinies
  Widget get welcomeAnimation => loadLottieAnimation(
    'welcome_animation.json',
    width: 200,
    height: 200,
  );

  Widget get successAnimation => loadLottieAnimation(
    'success_animation.json',
    width: 150,
    height: 150,
    repeat: false,
  );

  Widget get confettiAnimation => loadLottieAnimation(
    'confetti_animation.json',
    width: 300,
    height: 300,
    repeat: false,
  );

  Widget get fruitCollectionAnimation => loadLottieAnimation(
    'fruit_collection.json',
    width: 100,
    height: 100,
  );

  Widget get iceCreamAnimation => loadLottieAnimation(
    'ice_cream_maker.json',
    width: 120,
    height: 120,
  );

  Widget get loadingAnimation => loadLottieAnimation(
    'loading_animation.json',
    width: 80,
    height: 80,
  );

  Widget get trophyAnimation => loadLottieAnimation(
    'trophy_animation.json',
    width: 100,
    height: 100,
    repeat: false,
  );
}