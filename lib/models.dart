
class PoseModel {
  final String title;
  final String category;
  final String imageUrl;
  final bool isFavorite;

  const PoseModel({
    required this.title,
    required this.category,
    required this.imageUrl,
    this.isFavorite = false,
  });
}
