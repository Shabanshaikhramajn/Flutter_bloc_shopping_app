import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:shopping_app/application/bloc/splash/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final List<String> images = [
    'assets/img/alpha_1.png',
    'assets/img/alpha_2.png',
    'assets/img/alpha_3.png',
    'assets/img/alpha_splash1.png',
  ];
  int _currentIndex = 0;
  Timer? _timer;

  SplashCubit() : super(SplashInitial('assets/img/alpha_1.png')) {
    _startImageRotation();
  }

  void _startImageRotation() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _currentIndex = (_currentIndex + 1) % images.length;
      emit(SplashImageChanged(images[_currentIndex]));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
