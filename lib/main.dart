import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        // Definição de estilos de texto consistentes para toda a aplicação
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
          headlineMedium: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.indigo,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ),
      home: const LayoutDemoScreen(),
    );
  }
}

class LayoutDemoScreen extends StatelessWidget {
  const LayoutDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Layout Demo',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 4, // Sombra para dar profundidade
      ),
      body: SingleChildScrollView(
        // Padding externo para espaçamento das bordas da tela
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== CABEÇALHO PRINCIPAL =====
            // Demonstra: Container, Padding, Decoration, BoxShadow, BorderRadius
            Container(
              width: double.infinity, // Ocupa toda a largura disponível
              // Padding interno para espaçamento do conteúdo
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                // Gradiente linear para visual atrativo
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                // Cantos arredondados para design moderno
                borderRadius: BorderRadius.circular(20.0),
                // Sombra para efeito de elevação
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.flutter_dash,
                    size: 60,
                    color: Colors.white,
                  ),
                  // SizedBox para espaçamento vertical entre elementos
                  const SizedBox(height: 16),
                  Text(
                    'Conceitos de Layout Flutter',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Demonstração de Padding, Container, cantos arredondados e tipografia',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            // Espaçamento entre seções principais
            const SizedBox(height: 24),
            
            // ===== SEÇÃO DE CONCEITOS =====
            Text(
              'Conceitos Aplicados',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            
            // Grid responsivo para exibir os conceitos
            // Demonstra: GridView, shrinkWrap, physics
            GridView.count(
              shrinkWrap: true, // Permite que o GridView se ajuste ao conteúdo
              physics: const NeverScrollableScrollPhysics(), // Desabilita scroll interno
              crossAxisCount: 2, // 2 colunas
              crossAxisSpacing: 16, // Espaçamento horizontal entre colunas
              mainAxisSpacing: 16, // Espaçamento vertical entre linhas
              childAspectRatio: 1.2, // Proporção largura/altura dos cards
              children: [
                _buildConceptCard(
                  context,
                  'Padding',
                  'Espaçamento interno dos widgets',
                  Icons.space_bar,
                  Colors.green,
                ),
                _buildConceptCard(
                  context,
                  'Container',
                  'Widget personalizável com decoração',
                  Icons.crop_square,
                  Colors.orange,
                ),
                _buildConceptCard(
                  context,
                  'Cantos Arredondados',
                  'BorderRadius para design moderno',
                  Icons.rounded_corner,
                  Colors.purple,
                ),
                _buildConceptCard(
                  context,
                  'Tipografia',
                  'Estilos de texto consistentes',
                  Icons.text_fields,
                  Colors.teal,
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // ===== EXEMPLO DE LAYOUT COMPLEXO =====
            Text(
              'Exemplo de Layout',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            
            // Container principal com decoração completa
            Container(
              // Padding interno para espaçamento do conteúdo
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                // Cantos arredondados para visual moderno
                borderRadius: BorderRadius.circular(16.0),
                // Borda sutil para definição
                border: Border.all(color: Colors.grey[300]!),
                // Sombra para profundidade
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row para layout horizontal
                  Row(
                    children: [
                      // Container com ícone e decoração
                      Container(
                        // Padding interno para espaçamento do ícone
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          // Cantos arredondados para o container do ícone
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: const Icon(
                          Icons.info_outline,
                          color: Colors.blue,
                          size: 24,
                        ),
                      ),
                      // Espaçamento horizontal entre ícone e texto
                      const SizedBox(width: 16),
                      // Expanded para ocupar o espaço restante
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Layout Responsivo',
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Este exemplo demonstra como usar diferentes widgets de layout para criar interfaces responsivas e visualmente atrativas.',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Lista de itens com diferentes estilos
                  // Cada item demonstra Row, Container, Padding e Icon
                  _buildListItem(context, 'Padding para espaçamento consistente', Icons.space_bar),
                  _buildListItem(context, 'Container com decoração personalizada', Icons.crop_square),
                  _buildListItem(context, 'BorderRadius para cantos arredondados', Icons.rounded_corner),
                  _buildListItem(context, 'Tipografia hierárquica', Icons.text_fields),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // ===== BOTÃO DE AÇÃO =====
            // Demonstra: Container, Decoration, Material, InkWell
            Center(
              child: Container(
                width: double.infinity, // Ocupa toda a largura disponível
                height: 56,
                decoration: BoxDecoration(
                  // Gradiente para visual atrativo
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.indigo],
                  ),
                  // Cantos arredondados para botão moderno
                  borderRadius: BorderRadius.circular(28.0),
                  // Sombra para efeito de elevação
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                // Material para efeitos de toque
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    // BorderRadius para efeito de ripple
                    borderRadius: BorderRadius.circular(28.0),
                    onTap: () {
                      // SnackBar para feedback do usuário
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Layout Flutter aplicado com sucesso!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: const Center(
                      child: Text(
                        'Aplicar Conceitos',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== MÉTODO PARA CONSTRUIR CARDS DE CONCEITOS =====
  // Demonstra: Container, Padding, Decoration, Column, Icon
  Widget _buildConceptCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Container(
      // Padding interno para espaçamento do conteúdo
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        // Cantos arredondados para visual moderno
        borderRadius: BorderRadius.circular(16.0),
        // Borda colorida para destaque
        border: Border.all(color: color.withValues(alpha: 0.2)),
        // Sombra para profundidade
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Container para o ícone com decoração
          Container(
            // Padding interno para espaçamento do ícone
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              // Cantos arredondados para o container do ícone
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(
              icon,
              size: 32,
              color: color,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 16,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ===== MÉTODO PARA CONSTRUIR ITENS DA LISTA =====
  // Demonstra: Padding, Row, Container, Icon, Expanded
  Widget _buildListItem(BuildContext context, String text, IconData icon) {
    return Padding(
      // Padding vertical para espaçamento entre itens
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          // Container para o ícone com decoração
          Container(
            // Padding interno para espaçamento do ícone
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              // Cantos arredondados para o container do ícone
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              icon,
              size: 20,
              color: Colors.blue[700],
            ),
          ),
          // Espaçamento horizontal entre ícone e texto
          const SizedBox(width: 12),
          // Expanded para ocupar o espaço restante
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
