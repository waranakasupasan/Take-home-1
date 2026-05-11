class Student {
  final String? id;
  final String name;
  final String studentId;
  final String email;
  final String course;
  final int age;

  Student({
    this.id,
    required this.name,
    required this.studentId,
    required this.email,
    required this.course,
    required this.age,
  });

  // Convert Student object to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'studentId': studentId,
      'email': email,
      'course': course,
      'age': age,
    };
  }

  // Create Student object from JSON
  factory Student.fromJson(Map<String, dynamic> json, String documentId) {
    return Student(
      id: documentId,
      name: json['name'] ?? '',
      studentId: json['studentId'] ?? '',
      email: json['email'] ?? '',
      course: json['course'] ?? '',
      age: json['age'] ?? 0,
    );
  }

  // Copy with method for updates
  Student copyWith({
    String? id,
    String? name,
    String? studentId,
    String? email,
    String? course,
    int? age,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      studentId: studentId ?? this.studentId,
      email: email ?? this.email,
      course: course ?? this.course,
      age: age ?? this.age,
    );
  }
}
