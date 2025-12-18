class Article {
  final String title;
  final String description;
  final String imageUrl;
  final String source;
  final String url;

  Article({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      source: json['source']['name'] ?? '',
      url: json['url'] ?? '',
    );
  }

  // 🔹 REQUIRED FOR DATABASE
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'source': source,
      'url': url,
    };
  }

  // 🔹 REQUIRED WHEN READING FROM DATABASE
  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      title: map['title'],
      description: map['description'],
      imageUrl: map['imageUrl'],
      source: map['source'],
      url: map['url'], // ← THIS FIXES YOUR ERROR
    );
  }
}
