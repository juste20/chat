class User {
  final String fname;
  final String lname;
  final String title;
  final String email;
  final String? imageUrl;

  User({
    required this.fname,
    required this.lname,
    required this.title,
    required this.email,
    this.imageUrl,
  });
}
