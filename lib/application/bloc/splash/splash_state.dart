import 'package:equatable/equatable.dart';

abstract class SplashState extends Equatable {
  final String imagePath;
  const SplashState(this.imagePath);

  @override
  List<Object> get props => [imagePath];
}

class SplashInitial extends SplashState {
  const SplashInitial(String imagePath) : super(imagePath);
}

class SplashImageChanged extends SplashState {
  const SplashImageChanged(String imagePath) : super(imagePath);
}
