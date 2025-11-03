import 'package:flutter/material.dart';
import '../models/recipe.dart';

typedef DeleteCallback = void Function(int index);
typedef TapCallback = void Function(Recipe recipe, int index);

class RecipesListView extends StatelessWidget {
  final String categoria;
  final List<Recipe> recipes;
  final DeleteCallback onDelete;
  final TapCallback onTap;


  const RecipesListView({Key? key, required this.categoria, required this.recipes, required this.onDelete, required this.onTap}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final r = recipes[index];
        return Dismissible(
          key: ValueKey(r.title + index.toString()),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 16),
            color: Colors.red,
            child: Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) => onDelete(index),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: EdgeInsets.all(12),
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(r.imageUrl),
              ),
              title: Text(r.title),
              subtitle: Text(r.description, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => onTap(r, index),
            ),
          ),
        );
      },
    );
  }
}