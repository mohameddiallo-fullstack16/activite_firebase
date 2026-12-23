import 'package:material_ui/material_ui.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _icone(Icons.phone, 'TEL'),
          _icone(Icons.mail, 'MAIL'),
          _icone(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }

  Widget _icone(IconData icone, String etiquette) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink),
        const SizedBox(height: 4),
        Text(etiquette, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }
}
