import 'user.dart';

class ChatMessage {
  const ChatMessage({
    required this.author,
    required this.text,
    required this.time,
    this.mine = false,
  });

  final String author;
  final String text;
  final String time;
  final bool mine;

  String get initials => initialsOf(author);
}

class ForumThread {
  ForumThread({
    required this.id,
    required this.courseName,
    required this.title,
    required this.body,
    required this.author,
    required this.timeAgo,
    required this.messages,
  });

  final String id;
  final String courseName;
  final String title;
  final String body;
  final String author;
  final String timeAgo;
  final List<ChatMessage> messages;

  String get initials => initialsOf(author);
  int get replies => messages.length;

  ForumThread copyWith({List<ChatMessage>? messages}) {
    return ForumThread(
      id: id,
      courseName: courseName,
      title: title,
      body: body,
      author: author,
      timeAgo: timeAgo,
      messages: messages ?? this.messages,
    );
  }
}

class AiMessage {
  const AiMessage({required this.text, required this.mine, required this.time});

  final String text;
  final bool mine;
  final String time;
}

