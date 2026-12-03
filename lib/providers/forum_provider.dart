import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/mock_data.dart';
import '../models/models.dart';
import 'auth_provider.dart';

part 'forum_provider.g.dart';

@riverpod
class Forum extends _$Forum {
  @override
  List<ForumThread> build() => AppData.seedThreads();

  void addThread({required String title, required String courseName, required String body}) {
    final user = ref.read(authProvider).user;
    final author = user.nickname.isEmpty ? user.name : user.nickname;
    final thread = ForumThread(
      id: 't${state.length + 1}',
      courseName: courseName,
      title: title,
      body: body,
      author: author,
      timeAgo: 'Baru saja',
      messages: <ChatMessage>[
        ChatMessage(author: author, text: body, time: 'Sekarang', mine: true),
      ],
    );
    state = <ForumThread>[thread, ...state];
  }

  void addReply(String threadId, String text) {
    state = [
      for (final thread in state)
        if (thread.id == threadId)
          thread.copyWith(
            messages: [
              ...thread.messages,
              ChatMessage(author: 'Kamu', text: text, time: 'Sekarang', mine: true),
            ],
          )
        else
          thread,
    ];
  }
}

@riverpod
ForumThread? threadById(Ref ref, String id) {
  final threads = ref.watch(forumProvider);
  for (final thread in threads) {
    if (thread.id == id) return thread;
  }
  return null;
}
