import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     /*  drawer: SizedBox(
        width: 200,
        child: Drawer(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: DrawerHeader(
                    decoration: BoxDecoration(color: Colors.green),
                    child: Row(
                      children: [Text("Menu", style: TextStyle(fontSize: 30))],
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text("Acceuil", style: TextStyle(color: Colors.amber)),
                  onTap: () {
                    print("vous avez clique sur le menu accueil");
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/page-accueil',
                      (predicate) => false,
                    );
                  },
                  trailing: Icon(Icons.chevron_right),
                ),
                ListTile( 
                  title: Text('boutique'),
                  leading: Icon(Icons.shopping_cart),
                  onTap: () {
                    print("vous avez cliquue sur le menu boutique");
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/page-boutique',
                      (predicate) => false,
                    );
                  },
                  trailing: Icon(Icons.chevron_right),
                ),
                ListTile(
                  title: Text('compte'),
                  leading: Icon(Icons.countertops),
                  onTap: () {
                    print("vous avez cliquue sur le menu compteur");
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/page-compteur',
                      (predicate) => false,
                    );
                  },
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ),
      ), */
      drawer: SizedBox(
        /* width: 200, */
        child: Drawer(
          backgroundColor: const Color.fromARGB(255, 205, 228, 231),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: DrawerHeader(
                    decoration: BoxDecoration(color: const Color.fromARGB(255, 122, 180, 207)),
                    child: Row(
                      children: [Text("Gmail",style: TextStyle(color: Colors.red))],
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.circle,color: Colors.blue,size: 20,),
                  title: Text("Active", style: TextStyle(color: Colors.black)),
                  trailing: Icon(Icons.chevron_right),
                ),
                
                ListTile(
                  leading: Icon(Icons.edit),
                  title: Text("Ajouter un etat"),
                ),
                Divider(color: Colors.black,),
                ListTile( 
                  title: Text('Toutes le boites'),
                  leading: Icon(Icons.inbox_outlined),
                ),
                ListTile(
                  title: Text('Boite de reception'),
                  leading: Icon(Icons.inbox),
                  trailing:Text("113"),
                ),
                ListTile(
                  title: Text("Tous les libelles"),
                ),
                ListTile(
                  leading: Icon(Icons.star_border),
                  title: Text("Messages suivis"),
                ),
                ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text("En attente"),
                ),
                ListTile(
                  leading: Icon(Icons.label_important_outline),
                  title: Text("important"),
                  trailing: Text("10"),
                ),
                ListTile(
                  leading: Icon(Icons.send),
                  title: Text("Envoyees"),
                ),
                ListTile(
                  leading: Icon(Icons.schedule_send),
                  title: Text("Planifie"),
                ),
                 ListTile(
                  leading: Icon(Icons.outbox_outlined),
                  title: Text("Boite d'envoi"),
                ),
                 ListTile(
                  leading: Icon(Icons.drafts_outlined),
                  title: Text("Brouillons"),
                ),
                ListTile(
                  leading: Icon(Icons.mail_outline),
                  title: Text("Tous les messages"),
                  trailing: Text("114"),
                ),
                ListTile(
                  leading: Icon(Icons.report),
                  title: Text("Spam"),
                  trailing: CircleAvatar(),
                ),
                ListTile(
                  leading: Icon(Icons.delete_outline),
                  title: Text("Corbeille"),
                  
                ),
                ListTile(
                  leading: Icon(Icons.block),
                  title: Text("Gerer abonnements"),
                  trailing: Text('Nouveau',selectionColor: Colors.blueAccent,),
                ),
                ListTile(
                  leading: Text('Applications Google'),
                ),
                ListTile(
                  leading: Icon(Icons.calendar_today),
                  title: Text("Agenda"),
                  
                ),
                ListTile(
                  leading: Icon(Icons.contacts),
                  title: Text("contacts"),
                ),
                Divider( color: Colors.blueAccent,),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Parametres"),
                ),
                ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text("Aide et commentaires"),
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          Icon(Icons.person),
          IconButton(
            onPressed: () {
              print("vous avez cliquer sur le bouton de la boutique");
              Navigator.pushNamed(context, "/page-boutique");
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                width: 200,
                height: 200,
                padding: EdgeInsets.all(20),
                child: Text(' DBE6 - ISEPAT 2026',
                style: TextStyle(color: Colors.white),),
              ),
              SizedBox(height: 20),
              Container(
                width: 40,
                height: 40,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text("10",
                style: TextStyle(color: Colors.white,fontSize: 18),),
              )
              
            ],
          ),
        ),
      ),
    );
  }
}
