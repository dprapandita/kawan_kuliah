import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/mock_data.dart';
import '../models/models.dart';

part 'content_provider.g.dart';

@riverpod
List<FaqItem> faqs(Ref ref) => AppData.faqs;

@riverpod
List<StudyMaterial> studyMaterials(Ref ref) => AppData.materials;

@riverpod
List<QuizModel> quizModels(Ref ref) => AppData.quizModels;

@riverpod
List<AppNotification> notifications(Ref ref) => AppData.notifications;

@riverpod
List<LeaderboardEntry> leaderboard(Ref ref, String scope) {
  switch (scope) {
    case 'university':
      return AppData.leaderboardUniversity;
    case 'faculty':
      return AppData.leaderboardFaculty;
    case 'major':
      return AppData.leaderboardMajor;
    default:
      return AppData.leaderboardGlobal;
  }
}
