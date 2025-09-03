import 'package:flutter/material.dart';
import '../widgets/concept_card.dart';
import '../widgets/layout_example.dart';

class LayoutDemoScreen extends StatelessWidget {
  final bool isDarkMode;
  final int currentColorIndex;
  final List<Color> colorOptions;
  final VoidCallback onToggleTheme;
  final VoidCallback onChangeColor;

  const LayoutDemoScreen({
    super.key,
    required this.isDarkMode,
    required this.currentColorIndex,
    required this.colorOptions,
    required this.onToggleTheme,
    required this.onChangeColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App em Flutter ✨'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: Icon(Icons.palette, color: colorScheme.onPrimary),
            onPressed: onChangeColor,
            tooltip: 'Alterar Cor',
          ),
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: colorScheme.onPrimary,
            ),
            onPressed: onToggleTheme,
            tooltip: isDarkMode ? 'Modo Claro' : 'Modo Escuro',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, colorScheme, textTheme),
            const SizedBox(height: 24),
            _buildConceptsSection(context, colorScheme, textTheme),
            const SizedBox(height: 24),
            LayoutExample(colorScheme: colorScheme, textTheme: textTheme),
            const SizedBox(height: 24),
            _buildActionButton(context, colorScheme, textTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, ColorScheme colorScheme, TextTheme textTheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(Icons.flutter_dash, size: 60, color: colorScheme.onPrimary),
          const SizedBox(height: 16),
          Text(
            'Conceitos de Layout Flutter',
            style: textTheme.headlineLarge?.copyWith(
              color: colorScheme.onPrimary,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Demonstração de Padding, Container, cantos arredondados, tipografia e temas',
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onPrimary.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConceptsSection(
      BuildContext context, ColorScheme colorScheme, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Conceitos Aplicados',
          style: textTheme.headlineMedium?.copyWith(color: colorScheme.primary),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: [
            ConceptCard(
              title: 'Padding',
              description: 'Espaçamento interno dos widgets',
              icon: Icons.space_bar,
              color: colorScheme.primary,
            ),
            ConceptCard(
              title: 'Container',
              description: 'Widget personalizável com decoração',
              icon: Icons.crop_square,
              color: colorScheme.secondary,
            ),
            ConceptCard(
              title: 'Cantos Arredondados',
              description: 'BorderRadius para design moderno',
              icon: Icons.rounded_corner,
              color: colorScheme.tertiary,
            ),
            ConceptCard(
              title: 'Tipografia',
              description: 'Estilos de texto consistentes',
              icon: Icons.text_fields,
              color: colorScheme.primary,
            ),
            ConceptCard(
              title: 'ThemeData',
              description: 'Temas e cores consistentes',
              icon: Icons.palette,
              color: colorScheme.secondary,
            ),
            ConceptCard(
              title: 'ColorScheme',
              description: 'Sistema de cores organizado',
              icon: Icons.color_lens,
              color: colorScheme.tertiary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
      BuildContext context, ColorScheme colorScheme, TextTheme textTheme) {
    return Center(
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorScheme.primary, colorScheme.secondary],
          ),
          borderRadius: BorderRadius.circular(28.0),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28.0),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Layout Flutter com temas aplicado com sucesso!',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: colorScheme.onError),
                  ),
                  backgroundColor: colorScheme.error,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Center(
              child: Text(
                'Aplicar Conceitos',
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
