import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_provider.g.dart';

class QuizState {
  const QuizState({
    this.selectedMaterials = const <int>{1},
    this.model,
    this.index = 0,
    this.selectedOption,
    this.answers = const <int, int>{},
    this.essayAnswers = const <int, String>{},
    this.finished = false,
  });

  final Set<int> selectedMaterials;
  final String? model;
  final int index;
  final int? selectedOption;
  final Map<int, int> answers;
  final Map<int, String> essayAnswers;
  final bool finished;

  QuizState copyWith({
    Set<int>? selectedMaterials,
    String? model,
    int? index,
    int? selectedOption,
    bool clearSelectedOption = false,
    Map<int, int>? answers,
    Map<int, String>? essayAnswers,
    bool? finished,
  }) {
    return QuizState(
      selectedMaterials: selectedMaterials ?? this.selectedMaterials,
      model: model ?? this.model,
      index: index ?? this.index,
      selectedOption: clearSelectedOption ? null : (selectedOption ?? this.selectedOption),
      answers: answers ?? this.answers,
      essayAnswers: essayAnswers ?? this.essayAnswers,
      finished: finished ?? this.finished,
    );
  }
}

@riverpod
class Quiz extends _$Quiz {
  @override
  QuizState build() => const QuizState();

  void toggleMaterial(int index) {
    final selected = Set<int>.from(state.selectedMaterials);
    if (!selected.remove(index)) selected.add(index);
    state = state.copyWith(selectedMaterials: selected);
  }

  void chooseModel(String model) {
    state = state.copyWith(
      model: model,
      index: 0,
      clearSelectedOption: true,
      answers: const <int, int>{},
      essayAnswers: const <int, String>{},
      finished: false,
    );
  }

  void selectOption(int option) {
    final answers = Map<int, int>.from(state.answers)..[state.index] = option;
    state = state.copyWith(selectedOption: option, answers: answers);
  }

  void saveEssay(String text) {
    final essayAnswers = Map<int, String>.from(state.essayAnswers)..[state.index] = text;
    state = state.copyWith(essayAnswers: essayAnswers);
  }

  void nextQuestion(int total) {
    if (state.index >= total - 1) {
      state = state.copyWith(finished: true);
      return;
    }
    final next = state.index + 1;
    state = state.copyWith(
      index: next,
      selectedOption: state.answers[next],
      clearSelectedOption: state.answers[next] == null,
    );
  }

  void previousQuestion() {
    if (state.index == 0) return;
    final previous = state.index - 1;
    state = state.copyWith(
      index: previous,
      selectedOption: state.answers[previous],
      clearSelectedOption: state.answers[previous] == null,
    );
  }

  void restart() {
    state = state.copyWith(
      index: 0,
      clearSelectedOption: true,
      answers: const <int, int>{},
      essayAnswers: const <int, String>{},
      finished: false,
    );
  }

  void reset() {
    state = const QuizState();
  }
}
