class Note {
  final String? id;
  final String title;
  final String content;
  final DateTime createdAt;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'].toString(),
      title:
          json['name'] ??
          json['title'] ??
          'No Title', // adapting to reqres.in 'name' field for demo
      content:
          json['job'] ??
          json['content'] ??
          'No Content', // adapting to reqres.in 'job' field for demo
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'content': content};
  }
}
