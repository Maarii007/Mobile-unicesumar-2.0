import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Filmes')),
        body: FilmesListView(filmes: [
          const FilmeItem(
            titulo: 'O Diabo Veste Prada',
            imageUrl: 'filme.jpg',
          ),
          
          const FilmeItem(
            titulo: 'Senhor dos Anéis',
            imageUrl: 'senhorjpg.jpg',
          ),

          const FilmeItem(
            titulo: 'A Salvação', 
            imageUrl: 'salvacao.png',
            ),

            const FilmeItem(
            titulo: 'Titanic', 
            imageUrl: 'titanic.jpg',
            ),

            const FilmeItem(
            titulo: 'Bastardos Inglórios', 
            imageUrl: 'filme2.jpg',
            ),

            const FilmeItem(
            titulo: 'Interstellar', 
            imageUrl: 'Interstellar.png',
            ),

            const FilmeItem(
            titulo: 'Dragon Ball Z: A Batalha dos Deuses', 
            imageUrl: 'goku.jpg',
            ),
        ]),
      ),
    );
  }
}

class FilmesListView extends StatelessWidget {
  const FilmesListView({super.key, required this.filmes});

  final List<FilmeItem> filmes;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        for (final FilmeItem filme in filmes)
          Center(
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(bottom: 16),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 27 / 40,
                    child: Image.asset(
                      filme.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return Container(
                          color: const Color(0xFFB0BEC5),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.broken_image_rounded,
                            color: Colors.white,
                            size: 40,
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      filme.titulo,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}