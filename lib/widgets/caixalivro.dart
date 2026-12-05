import 'package:flutter/material.dart';

class CaixaLivro extends StatelessWidget {
  final String titulo;
  final String autor;
  final String sinopse;

  final bool isExpanded;
  final VoidCallback onTap;

  const CaixaLivro({
    super.key,
    required this.titulo,
    required this.sinopse,
    required this.autor,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
        width: isExpanded ? 300 : 155,
        // Altura fixa para comportar o conteúdo e o divisor
        height: 210,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(18),
        ),
        // ClipRect evita erro de overflow enquanto a largura está animando
        child: ClipRect(
          child: Row(
            children: [
              // Coluna esquerda: ícone/capa e título
              SizedBox(
                width: 130,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 140,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: 0.2,
                        ), // Destaque sutil para a "capa"
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.menu_book,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      titulo,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 5),
                    Text(
                      autor,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              // Área expandida ao lado com a sinopse
              if (isExpanded) ...[
                const VerticalDivider(
                  color: Colors.white38,
                  thickness: 2,
                  width: 16,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      sinopse,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
