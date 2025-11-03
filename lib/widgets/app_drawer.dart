import 'package:flutter/material.dart';
import '../screens/settings_page.dart';
import '../screens/about_page.dart';


class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepOrange),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                Text('Receitas Favoritas', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Seu caderninho digital de receitas', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Configurações'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage())),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Sobre'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutPage())),
          ),
        ],
      ),
    );
  }
}