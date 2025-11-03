class Recipe {
  String title;
  String description;
  List<String> ingredients;
  List<String> steps;
  String imageUrl;


  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.imageUrl,
  });

  Recipe copy() => Recipe(
    title: title,
    description: description,
    ingredients: List<String>.from(ingredients),
    steps: List<String>.from(steps),
    imageUrl: imageUrl,
  );
}