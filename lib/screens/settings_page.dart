import 'package:flutter/material.dart';


class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Configurações')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ListTile(title: Text('Tema'), subtitle: Text('Ajustes de aparência — não implementado')),
          ListTile(title: Text('Backup'), subtitle: Text('Salvar e restaurar receitas — não implementado')),
        ],
      ),
    );
  }
}