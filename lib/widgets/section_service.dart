import 'package:material_ui/material_ui.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Row(
        children: [
          Expanded(child: _image('assets/images/images02.jpg')),
          const SizedBox(width: 16),
          Expanded(child: _image('assets/images/images03.jpg')),
        ],
      ),
    );
  }

  Widget _image(String chemin) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        chemin,
        height: 110,
        fit: BoxFit.cover,
        semanticLabel: 'Rubrique du magazine',
      ),
    );
  }
}
