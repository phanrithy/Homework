import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final pic =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3iQjUy-e22qGfQqKz1CeExflPQM7JTCGmyg&s";
        
        bool dark = context.watch<DarkLogic>().dark;
        bool isGridStyle = context.watch<GridStyleLogic>().isGridStyle;
    return Scaffold(
      appBar: AppBar(title: Text("Settings"),),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(radius: 100, backgroundImage: NetworkImage(pic), )
          ),
          Divider(),
          Card(
            child: ListTile(
              leading: Icon(Icons.style),
              title: Text("Switched to ${dark ? "Dark" : "Light"} Mode"),
              trailing: Icon(dark ? Icons.light_mode : Icons.dark_mode),
              onTap: (){
                context.read<DarkLogic>().toggleDark();
              }),),
              Card(
                child: ListTile(
                  leading: Icon(Icons.style),
                  title: Text("SWitched to ${isGridStyle ? "Grid" : "List"} Style"),
                  trailing: Icon(isGridStyle ? Icons.grid_view : Icons.list),
                  onTap: (){
                    context.read<GridStyleLogic>().toggleStyle();
                  },
                ),
              ),
        ]
      )
    );
  }
}