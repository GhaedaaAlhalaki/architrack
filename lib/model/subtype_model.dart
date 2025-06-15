class Subtype {
  final String title;
  final String imagePath;
  final String description;

  Subtype({
    required this.title,
    required this.imagePath,
    required this.description,
  });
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
