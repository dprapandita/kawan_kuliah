import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/models.dart';

part 'chat_provider.g.dart';

class ChatState {
  const ChatState({
    this.messages = const <AiMessage>[],
    this.selectedDocuments = const <String>{},
    this.isSending = false,
  });

  final List<AiMessage> messages;
  final Set<String> selectedDocuments;
  final bool isSending;

  ChatState copyWith({
    List<AiMessage>? messages,
    Set<String>? selectedDocuments,
    bool? isSending,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      selectedDocuments: selectedDocuments ?? this.selectedDocuments,
      isSending: isSending ?? this.isSending,
    );
  }
}

@riverpod
class Chat extends _$Chat {
  @override
  ChatState build(String courseId) => const ChatState();

  void toggleDocument(String name) {
    final selected = Set<String>.from(state.selectedDocuments);
    if (!selected.remove(name)) selected.add(name);
    state = state.copyWith(selectedDocuments: selected);
  }

  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isSending) return;

    final now = _clock();
    final userMessage = AiMessage(text: trimmed, mine: true, time: now);
    state = state.copyWith(messages: [...state.messages, userMessage], isSending: true);

    await Future<void>.delayed(const Duration(milliseconds: 600));
    final reply = _reply(trimmed);
    state = state.copyWith(
      messages: [...state.messages, AiMessage(text: reply, mine: false, time: _clock())],
      isSending: false,
    );
  }

  String _reply(String question) {
    if (state.selectedDocuments.isNotEmpty) {
      final docs = state.selectedDocuments.join(', ');
      return 'Berdasarkan dokumen $docs, materi ini membahas konsep utama yang kamu tanyakan. '
          'Coba hubungkan jawabanmu dengan ringkasan materi dan contoh pada dokumen tersebut. '
          'Apakah kamu ingin penjelasan langkah demi langkah?';
    }
    return 'Pertanyaanmu tentang "$question" menarik. Mulai dari definisi inti, lalu lihat contoh penerapannya. '
        'Pilih dokumen di bawah agar aku bisa menjawab berdasarkan materimu.';
  }

  String _clock() {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
