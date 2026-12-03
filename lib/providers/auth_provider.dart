import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/mock_data.dart';
import '../models/models.dart';

part 'auth_provider.g.dart';

class AuthState {
  const AuthState({required this.user, required this.isLoggedIn});

  final UserProfile user;
  final bool isLoggedIn;

  AuthState copyWith({UserProfile? user, bool? isLoggedIn}) {
    return AuthState(
      user: user ?? this.user,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}

@riverpod
class Auth extends _$Auth {
  @override
  AuthState build() => const AuthState(user: AppData.profile, isLoggedIn: false);

  void login(String email) {
    state = state.copyWith(user: state.user.copyWith(email: email), isLoggedIn: true);
  }

  void register({
    required String name,
    required String email,
    required String university,
    required String faculty,
    required String major,
    required String nickname,
    required int semester,
  }) {
    state = AuthState(
      user: state.user.copyWith(
        name: name,
        email: email,
        university: university,
        faculty: faculty,
        major: major,
        nickname: nickname,
        semester: semester,
      ),
      isLoggedIn: false,
    );
  }

  void logout() {
    state = state.copyWith(isLoggedIn: false);
  }

  void updateProfile({
    required String fullName,
    required String nick,
    required int semester,
    bool? photo,
  }) {
    state = state.copyWith(
      user: state.user.copyWith(
        name: fullName,
        nickname: nick,
        semester: semester,
        hasPhoto: photo,
      ),
    );
  }

  void setHasPhoto(bool value) {
    state = state.copyWith(user: state.user.copyWith(hasPhoto: value));
  }
}
