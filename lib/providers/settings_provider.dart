import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_provider.g.dart';

class SettingsState {
  const SettingsState({
    this.themeMode = ThemeMode.light,
    this.notifReminder = true,
    this.notifForum = true,
    this.forumPrivacy = true,
  });

  final ThemeMode themeMode;
  final bool notifReminder;
  final bool notifForum;
  final bool forumPrivacy;

  SettingsState copyWith({
    ThemeMode? themeMode,
    bool? notifReminder,
    bool? notifForum,
    bool? forumPrivacy,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      notifReminder: notifReminder ?? this.notifReminder,
      notifForum: notifForum ?? this.notifForum,
      forumPrivacy: forumPrivacy ?? this.forumPrivacy,
    );
  }
}

@riverpod
class Settings extends _$Settings {
  @override
  SettingsState build() => const SettingsState();

  void toggleDarkMode(bool value) {
    state = state.copyWith(themeMode: value ? ThemeMode.dark : ThemeMode.light);
  }

  void setNotifReminder(bool value) {
    state = state.copyWith(notifReminder: value);
  }

  void setNotifForum(bool value) {
    state = state.copyWith(notifForum: value);
  }

  void setForumPrivacy(bool value) {
    state = state.copyWith(forumPrivacy: value);
  }
}
