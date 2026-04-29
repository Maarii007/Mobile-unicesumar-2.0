import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FilmeItem {
  const FilmeItem({
    required this.titulo,
    required this.imageUrl,
  });

  final String titulo;
  final String imageUrl;
}