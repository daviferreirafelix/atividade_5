import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as _m;
import '../models/recipe.dart' as _r;
import 'recipe_detail_page.dart' as _d;
import 'recipe_edit_page.dart' as _e;
import '../models/recipe.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback? onEditRequested;

  const RecipeDetailPage({Key? key, required this.recipe, this.onEditRequested})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                recipe.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            SizedBox(height: 12),
            Text(recipe.description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 12),
            Text(
              'Ingredientes',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            ...recipe.ingredients.map(
              (i) => ListTile(leading: Icon(Icons.check), title: Text(i)),
            ),
            Text(
              'Modo de preparo',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            ...recipe.steps.asMap().entries.map(
              (e) => ListTile(
                leading: CircleAvatar(child: Text('${e.key + 1}')),
                title: Text(e.value),
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back),
                  label: Text('Voltar'),
                ),
                SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final result = await Navigator.push<_e.AddEditResult?>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => _e.RecipeEditPage(
                          recipe: recipe.copy(),
                          categorias: null,
                        ),
                      ),
                    );
                    if (result != null && result.onSave != null)
                      result.onSave!();
                  },
                  icon: Icon(Icons.edit),
                  label: Text('Editar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RecipeDetailPageProxy extends _m.StatelessWidget {
  final _r.Recipe recipe;
  final String categoria;
  final int index;
  final void Function(_r.Recipe) onSave;


  RecipeDetailPageProxy({required this.recipe, required this.categoria, required this.index, required this.onSave});


  @override
  _m.Widget build(_m.BuildContext context) {
    return _d.RecipeDetailPage(recipe: recipe, onEditRequested: () async {
      final result = await Navigator.push<_e.AddEditResult?>(
        context,
        _m.MaterialPageRoute(builder: (_) => _e.RecipeEditPage(recipe: recipe.copy(), categorias: [categoria], initialCategoria: categoria)),
      );
      if (result != null) {
        onSave(result.recipe);
      }
    });
  }
}
