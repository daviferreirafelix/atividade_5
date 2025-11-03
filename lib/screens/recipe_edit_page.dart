import 'package:flutter/material.dart';
import '../models/recipe.dart';

class AddEditResult {
  final String categoria;
  final Recipe recipe;
  final VoidCallback? onSave;
  AddEditResult({required this.categoria, required this.recipe, this.onSave});
}

class RecipeEditPage extends StatefulWidget {
  final Recipe? recipe; // se null -> criar nova
  final List<String>?
  categorias; // se fornecido, mostra dropdown; se null, ocultar (edição simples)
  final String? initialCategoria;

  RecipeEditPage({this.recipe, this.categorias, this.initialCategoria});

  @override
  _RecipeEditPageState createState() => _RecipeEditPageState();
}

class _RecipeEditPageState extends State<RecipeEditPage> {
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;
  late TextEditingController imageCtrl;
  late TextEditingController ingredientsCtrl;
  late TextEditingController stepsCtrl;
  String? selectedCategoria;

  @override
  void initState() {
    super.initState();
    final r = widget.recipe;
    titleCtrl = TextEditingController(text: r?.title ?? '');
    descCtrl = TextEditingController(text: r?.description ?? '');
    imageCtrl = TextEditingController(text: r?.imageUrl ?? '');
    ingredientsCtrl = TextEditingController(
      text: r != null ? r.ingredients.join('\n') : '',
    );
    stepsCtrl = TextEditingController(
      text: r != null ? r.steps.join('\n') : '',
    );
    selectedCategoria =
        widget.initialCategoria ??
        (widget.categorias != null && widget.categorias!.isNotEmpty
            ? widget.categorias!.first
            : null);
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    imageCtrl.dispose();
    ingredientsCtrl.dispose();
    stepsCtrl.dispose();
    super.dispose();
  }

  void save() {
    final newRecipe = Recipe(
      title: titleCtrl.text.trim(),
      description: descCtrl.text.trim(),
      imageUrl: imageCtrl.text.trim(),
      ingredients: ingredientsCtrl.text
          .split('\n')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList(),
      steps: stepsCtrl.text
          .split('\n')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList(),
    );
    final categoria = selectedCategoria ?? (widget.initialCategoria ?? 'Doces');
    Navigator.pop(
      context,
      AddEditResult(categoria: categoria, recipe: newRecipe, onSave: null),
    );
  }

  Widget build(BuildContext context) {
    final isEditing = widget.recipe != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Receita' : 'Nova Receita'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: 'Título'),
            ),
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(labelText: 'Descrição curta'),
            ),
            if (widget.categorias != null)
              DropdownButtonFormField<String>(
                value: selectedCategoria,
                items: widget.categorias!
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => selectedCategoria = v),
                decoration: InputDecoration(labelText: 'Categoria'),
              ),
            TextField(
              controller: imageCtrl,
              decoration: InputDecoration(labelText: 'URL da imagem'),
              keyboardType: TextInputType.url,
            ),
            SizedBox(height: 8),
            Text(
              'Ingredientes (uma por linha)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: ingredientsCtrl,
              decoration: InputDecoration(hintText: 'ex: 1 xícara de açúcar'),
              keyboardType: TextInputType.multiline,
              maxLines: 6,
            ),
            SizedBox(height: 8),
            Text(
              'Modo de preparo (uma etapa por linha)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: stepsCtrl,
              decoration: InputDecoration(
                hintText: 'ex: Misture os ingredientes',
              ),
              keyboardType: TextInputType.multiline,
              maxLines: 8,
            ),
            SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: save,
                  icon: Icon(Icons.save),
                  label: Text('Salvar'),
                ),
                SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                  label: Text('Cancelar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
