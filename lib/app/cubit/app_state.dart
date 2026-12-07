import 'package:book_shelf/core/constants/constants.dart';

class AppState {
  final RequestsStatus changeBottomNavStatus;
  final int currentIndex;
  const AppState({
    this.changeBottomNavStatus = RequestsStatus.initial,
    this.currentIndex = 0,
  });
  AppState copyWith({
    RequestsStatus? changeBottomNavStatus,
    int? currentIndex,
  }) {
    return AppState(
      changeBottomNavStatus:
          changeBottomNavStatus ?? this.changeBottomNavStatus,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
