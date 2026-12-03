import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/mock_data.dart';
import '../models/models.dart';

part 'courses_provider.g.dart';

@riverpod
class Courses extends _$Courses {
  @override
  List<Course> build() => AppData.seedCourses();

  void addCourse({
    required String courseName,
    required String lecturerName,
    required String room,
    required int sks,
    required String schedule,
    required String summary,
  }) {
    state = <Course>[
      ...state,
      Course(
        id: 'c${state.length + 1}',
        name: courseName,
        sks: sks,
        lecturer: lecturerName,
        classRoom: room,
        schedule: schedule,
        summary: summary,
      ),
    ];
  }

  void addDocument(String courseId, CourseDocument document) {
    state = [
      for (final course in state)
        if (course.id == courseId)
          course.copyWith(documents: [...course.documents, document])
        else
          course,
    ];
  }

  void removeDocuments(String courseId, Iterable<CourseDocument> documents) {
    state = [
      for (final course in state)
        if (course.id == courseId)
          course.copyWith(documents: course.documents.where((d) => !documents.contains(d)).toList())
        else
          course,
    ];
  }
}

@riverpod
Course? courseById(Ref ref, String id) {
  final courses = ref.watch(coursesProvider);
  for (final course in courses) {
    if (course.id == id) return course;
  }
  return null;
}
