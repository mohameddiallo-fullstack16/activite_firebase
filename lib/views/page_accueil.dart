import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});
  late final _controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pink),
              child: Text(
                'Magazine Infos',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: _controller),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: _controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/magazine01.jpg',
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              semanticLabel: 'Couverture du magazine',
            ),
            const SectionTitre(),
            const SectionTexte(),
            const SectionIcone(),
            const SectionService(),
          ],
        ),
      ),
    );
  }
}
