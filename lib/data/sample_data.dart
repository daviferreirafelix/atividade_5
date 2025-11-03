import '../models/recipe.dart';

final Map<String, List<Recipe>> initialData = {
  'Doces': [
    Recipe(
      title: 'Brigadeiro',
      description: 'Docinho brasileiro clássico, molinho e de chocolate.',
      ingredients: [
        '1 lata de leite condensado',
        '1 col. manteiga',
        '3 col. chocolate em pó',
        'Granulado',
      ],
      steps: [
        'Misture tudo e cozinhe.',
        'Espere esfriar, faça bolinhas e passe no granulado.',
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1601972599720-97d3a45b1c85?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Pudim',
      description: 'Pudim cremoso com calda.',
      ingredients: ['Leite condensado', 'Leite', 'Ovos', 'Açúcar'],
      steps: ['Faça a calda', 'Bata os ingredientes e asse em banho-maria.'],
      imageUrl:
          'https://images.unsplash.com/photo-1627328715728-7bcc1b5db87d?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Brownie',
      description: 'Brownie denso e chocolatudo.',
      ingredients: ['Chocolate', 'Manteiga', 'Ovos', 'Açúcar', 'Farinha'],
      steps: ['Derreta, misture, asse.'],
      imageUrl:
          'https://images.unsplash.com/photo-1601050690597-3b8a99a4e469?auto=format&fit=crop&w=800&q=60',
    ),
  ],
  'Salgadas': [
    Recipe(
      title: 'Escondidinho',
      description: 'Purê cremoso com carne desfiada.',
      ingredients: ['Carne seca', 'Mandioca', 'Cebola', 'Creme de leite'],
      steps: ['Prepare purê', 'Refogue a carne', 'Monte e gratine.'],
      imageUrl:
          'https://images.unsplash.com/photo-1617196034932-6b1b5e707e5b?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Frango à Parmegiana',
      description: 'Peito empanado com molho e queijo.',
      ingredients: ['Peito de frango', 'Farinha', 'Ovo', 'Molho', 'Queijo'],
      steps: ['Empane e frite', 'Leve ao forno com molho e queijo.'],
      imageUrl:
          'https://images.unsplash.com/photo-1593560708920-73a1f5c3e6de?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Risoto de Cogumelos',
      description: 'Risoto cremoso com cogumelos.',
      ingredients: ['Arroz arbóreo', 'Cogumelos', 'Caldo', 'Cebola'],
      steps: ['Cozinhe o arroz com caldo', 'Misture cogumelos e finalize.'],
      imageUrl:
          'https://images.unsplash.com/photo-1617196034701-3d6f6e6d8c2d?auto=format&fit=crop&w=800&q=60',
    ),
  ],
  'Bebidas': [
    Recipe(
      title: 'Suco de Maracujá',
      description: 'Refrescante e tropical.',
      ingredients: ['Maracujá', 'Água', 'Açúcar'],
      steps: ['Bata a polpa com água e coe.'],
      imageUrl:
          'https://images.unsplash.com/photo-1617196034902-35a0e44b3c83?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Café Gelado',
      description: 'Café forte com gelo.',
      ingredients: ['Café', 'Gelo', 'Leite'],
      steps: ['Prepare o café e sirva com gelo.'],
      imageUrl:
          'https://images.unsplash.com/photo-1617196034718-5cf8a038be3b?auto=format&fit=crop&w=800&q=60',
    ),
    Recipe(
      title: 'Chá de Hortelã',
      description: 'Chá aromático e digestivo.',
      ingredients: ['Hortelã', 'Água'],
      steps: ['Infusão por 5-7 minutos.'],
      imageUrl:
          'https://images.unsplash.com/photo-1617196034899-91fb6a7e6f3f?auto=format&fit=crop&w=800&q=60',
    ),
  ],
};
