
import 'package:flutter/material.dart';
import 'package:fl_components/theme/app_theme.dart';

class CustomCardTipo3 extends StatelessWidget {

  // IMAGEN
  final String? imageUrl;
  final String? imageAsset;
  final IconData? icon;

  // INFORMACIÓN
  final String titulo;
  final String? subtitulo;
  final String descripcion;

  // INFORMACIÓN ADICIONAL
  final String? etiqueta;
  final String? precio;
  final double? valoracion;

  // BOTONES
  final String textoBoton;
  final String? textoBotonSecundario;

  final VoidCallback? onPressed;
  final VoidCallback? onPressedSecundario;

  const CustomCardTipo3({
    super.key,

    this.imageUrl,
    this.imageAsset,

    required this.titulo,
    this.subtitulo,
    required this.descripcion,
    this.icon,
    this.etiqueta,
    this.precio,
    this.valoracion,

    this.textoBoton = 'Ver más',
    this.textoBotonSecundario,

    this.onPressed,
    this.onPressedSecundario,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppTheme.borderRadius,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ==========================================
          // 1. IMAGEN
          // ==========================================

          if (imageUrl != null || imageAsset != null)

            SizedBox(
              width: double.infinity,
              height: 180,

              child: imageUrl != null
                  ? Image.network(
                      imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.broken_image, size: 50),
                        );
                      },
                    )
                  : Image.asset(
                      imageAsset!,
                      fit: BoxFit.cover,
                    ),
            ),

          // ==========================================
          // 2. INFORMACIÓN
          // ==========================================

          Padding(
            padding: const EdgeInsets.all(AppTheme.padding),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ETIQUETA
                if (etiqueta != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      etiqueta!,
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                const SizedBox(height: 10),

                // TÍTULO
                Text(
                  titulo,
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                // SUBTÍTULO
                if (subtitulo != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    subtitulo!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],

                const SizedBox(height: 10),

                // DESCRIPCIÓN
                Text(
                  descripcion,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 15),

                // ======================================
                // 3. PRECIO Y VALORACIÓN
                // ======================================

                if (precio != null || valoracion != null)

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      if (precio != null)
                        Text(
                          precio!,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),

                      if (valoracion != null)

                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 20,
                            ),

                            const SizedBox(width: 4),

                            Text(valoracion!.toString()),
                          ],
                        ),

                    ],
                  ),

                // ======================================
                // 4. BOTONES
                // ======================================

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                    if (textoBotonSecundario != null)

                      TextButton(
                        onPressed: onPressedSecundario,
                        child: Text(textoBotonSecundario!),
                      ),

                    const SizedBox(width: 5),

                    ElevatedButton(
                      onPressed: onPressed,
                      child: Text(textoBoton),
                    ),

                  ],
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}
