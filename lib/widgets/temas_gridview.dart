import 'package:flutter/material.dart';
import '../models/tema_item.dart';

class TemasGridView extends StatelessWidget {
  const TemasGridView({super.key, required this.temas});

  final List<TemaItem> temas;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      scrollDirection: Axis.horizontal,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.5,
      ),
      itemCount: temas.length,
      itemBuilder: (context, index) {
        final tema = temas[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(tema.imageUrl, fit: BoxFit.cover),
              Container(color: tema.cor.withOpacity(0.5)),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(
                    tema.nome,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}