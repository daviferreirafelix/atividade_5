import 'package:atividade5/screens/recipe_detail_page.dart';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../data/sample_data.dart';
import '../widgets/app_drawer.dart';
import '../widgets/recipes_list_view.dart';
import 'recipe_edit_page.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  late Map<String, List<Recipe>> recipes;
  int _currentIndex = 0;
  final List<String> categorias = ['Doces', 'Salgadas', 'Bebidas'];


  @override
  void initState() {
    super.initState();
// clona os dados iniciais para podermos modificar em runtime
    recipes = {
      for (var e in initialData.entries) e.key: e.value.map((r) => r.copy()).toList()
    };
  }


  void addRecipe(String categoria, Recipe recipe) {
    setState(() => recipes[categoria]!.insert(0, recipe));
  }


  void updateRecipe(String categoria, int index, Recipe newRecipe) {
    setState(() => recipes[categoria]![index] = newRecipe);
  }


  Recipe removeAt(String categoria, int index) {
    final removed = recipes[categoria]!.removeAt(index);
    setState(() {});
    return removed;
  }


  void insertAt(String categoria, int index, Recipe recipe) {
    setState(() => recipes[categoria]!.insert(index, recipe));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Receitas Favoritas')),
      drawer: AppDrawer(),
      body: IndexedStack(
        index: _currentIndex,
        children: categorias.map((cat) {
          return RecipesListView(
            categoria: cat,
            recipes: recipes[cat]!,
            onDelete: (idx) {
              final removed = removeAt(cat, idx);
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('Receita removida'),
                action: SnackBarAction(
                  label: 'Desfazer',
                  onPressed: () => insertAt(cat, idx, removed),
                ),
              ));
            },
            onTap: (recipe, index) async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RecipeDetailPageProxy(
                  recipe: recipe,
                  categoria: cat,
                  index: index,
                  onSave: (edited) => updateRecipe(cat, index, edited),
                )),
              );
            },
          );
        }).toList(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.cake), label: 'Doces'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Salgadas'),
          BottomNavigationBarItem(icon: Icon(Icons.local_cafe), label: 'Bebidas'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push<AddEditResult?>(
            context,
            MaterialPageRoute(builder: (_) => RecipeEditPage(categorias: categorias)),
          );
          if (result != null) addRecipe(result.categoria, result.recipe);
        },
      ),
    );
  }}