class Subtype {
  final int id;
  final String title;
  final String description;
  final String imagePath;

  Subtype({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  factory Subtype.fromJson(Map<String, dynamic> json) {
    return Subtype(
      id: json['id'],
      title: json['name_ar'] ?? '',  
      description: json['code'] ?? '', 
      imagePath: json['image_url'] ?? '', 
    );
  }
}



class Modification {
  
  final String phaseId;  
  final String content;  
  final DateTime date;

  Modification({
    required this.phaseId,
    required this.content,
    required this.date,
  });
}
