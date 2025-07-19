class Subtype {
  final int id;
  final String title;
  final String description;
  final String imagePath; // تأكد أنه String

  Subtype({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  factory Subtype.fromJson(Map<String, dynamic> json) {
    return Subtype(
      id: json['id'],
      title: json['name_ar'] ?? '',  // استخدم الحقل المناسب من JSON
      description: json['code'] ?? '', // أو حقل آخر مناسب
      imagePath: json['image_url'] ?? '', // هنا: اذا null استخدم ''
    );
  }
}



class Modification {
  
  final String phaseId;  // مثلا معرف المرحلة المرتبط بها التعديل
  final String content;  // نص التعديل
  final DateTime date;

  Modification({
    required this.phaseId,
    required this.content,
    required this.date,
  });
}
