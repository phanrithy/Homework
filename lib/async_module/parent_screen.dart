import 'package:flutter/material.dart';
import 'package:flutter_application_7/async_module/product_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'settings_screen.dart';
import 'search_screen.dart';
import 'movie_screen.dart';
import 'person_screen.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  @override
  Widget build(BuildContext context) {
    return PersistentTabView(tabs: [
      
      PersistentTabConfig(
        screen: MovieScreen(), 
        item: ItemConfig(
          icon: Icon(Icons.movie),
          title: "Movie",
          activeForegroundColor: Theme.of(context).colorScheme.primary ),),
          PersistentTabConfig(
        screen: PersonScreen(), 
        item: ItemConfig(
          icon: Icon(Icons.person),
          title: "Person",
          activeForegroundColor: Theme.of(context).colorScheme.primary ),),
          PersistentTabConfig(
            screen: ProductScreen(),
            item: ItemConfig(
              icon: Icon(Icons.home),
              title: "Home",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: SearchScreen(),
            item: ItemConfig(
              icon: Icon(Icons.search),
              title: "Search",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          PersistentTabConfig(
            screen: SettingsScreen(),
            item: ItemConfig(
              icon: Icon(Icons.settings),
              title: "Settings",
              activeForegroundColor: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
        navBarBuilder: (navBarConfig) => Style1BottomNavBar(
          navBarConfig: navBarConfig,
          navBarDecoration: NavBarDecoration(
            color: Theme.of(context).colorScheme.onInverseSurface,

          ),
        ),
    );
    
  }
}
  
  
