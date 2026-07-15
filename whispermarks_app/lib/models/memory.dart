class Memory {
  final int? id;
  final String title;
  final String content;
  final String category;

  Memory({
    this.id,
    required this.title,
    required this.content,
    required this.category,
  });

  factory Memory.fromJson(Map<String, dynamic> json) {
    return Memory(
      id: json["id"],
      title: json["title"],
      content: json["content"],
      category: json["category"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "content": content,
      "category": category,
    };
  }
}