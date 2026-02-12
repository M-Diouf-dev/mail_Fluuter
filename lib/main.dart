import 'dart:ui';

import 'package:app2_dbe6_isep_2026/views/page_accueil.dart';
import 'package:app2_dbe6_isep_2026/views/page_boutique.dart';
import 'package:app2_dbe6_isep_2026/views/page_compteur.dart';
import 'package:flutter/material.dart';

void main(){
runApp(MonApplication());
}
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //desactiver la baniere de debogage;
      debugShowCheckedModeBanner: false,

      //Route initial(Page d'entre :connexion/Accueil)
      initialRoute: 'page-accueil',
      routes: {
        '/page-accueil':(context) => PageAccueil(),
        '/page-compteur':(context) => PageCompteur(),
        '/page-boutique':(context) => PageBoutique(),

      },
      onUnknownRoute: (settings) => 
      MaterialPageRoute(builder: (context) => PageAccueil()),

      //Gestion des langues
      locale: Locale('en','EN'),
      
      /* locale: Locale('fr','FR'), */
      
      //gestion des  themes
      //Mode Claire
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
          centerTitle: true,
        )
      ),

      //Mode Sombre
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 30, 33, 233),
          foregroundColor: Colors.white,
          centerTitle: true,
        )
      ),
      
      
      //Mode Choisi
      themeMode: ThemeMode.system,
    );
  
  
  }
}

