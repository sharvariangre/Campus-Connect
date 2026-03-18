class FacultyModel {
  final String id;
  final String name;
  final String department;
  final String designation;
  final String qualifications;
  final String email;
  final String profileImage;
  final bool isActive;

  FacultyModel({
    required this.id,
    required this.name,
    required this.department,
    required this.designation,
    required this.qualifications,
    required this.email,
    required this.profileImage,
    required this.isActive,
  });

  factory FacultyModel.fromFirestore(String id, Map<String, dynamic> data) {
    return FacultyModel(
      id: id,
      name: data['name'] ?? '',
      department: data['department'] ?? '',
      designation: data['designation'] ?? '',
      qualifications: data['qualifications'] ?? '',
      email: data['email'] ?? '',
      profileImage: data['profileImage'] ?? '',
      isActive: data['isActive'] ?? true,
    );
  }
}
