class Recording {
  final String id;
  final String title;
  final String category;
  final String fileUrl;

  Recording({
    required this.id,
    required this.title,
    required this.category,
    required this.fileUrl,
  });

  factory Recording.fromMap(Map<String, dynamic> data, String documentId) {
    return Recording(
      id: documentId,
      title: data['title'] ?? '',
      category: data['category'] ?? 'Bandish',
      fileUrl: data['file_url'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'file_url': fileUrl,
    };
  }
}
