# 🚀 Flutter Layout Demo

Um projeto demonstrativo dos conceitos fundamentais de layout em Flutter, focado em **Padding**, **Container**, **BorderRadius** e **Tipografia**.

## 📋 Sobre o Projeto

Este projeto foi criado para demonstrar de forma prática e visual os conceitos essenciais de layout em Flutter. Cada seção da interface ilustra diferentes aspectos de design responsivo e organização visual.

## 🎯 Conceitos Demonstrados

### 1. **Padding (Espaçamento)**

- Espaçamento externo das bordas da tela
- Padding interno para conteúdo
- Espaçamento vertical e horizontal consistente

### 2. **Container (Widget Personalizável)**

- Decoração personalizada com BoxDecoration
- Controle de dimensões e posicionamento
- Aplicação de estilos visuais consistentes

### 3. **BorderRadius (Cantos Arredondados)**

- Design moderno com cantos suavizados
- Diferentes raios para diferentes elementos
- Visual atrativo e contemporâneo

### 4. **Tipografia Hierárquica**

- Sistema de estilos de texto consistente
- Hierarquia visual clara
- Legibilidade aprimorada

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK instalado
- Dart SDK
- Um editor de código (VS Code, Android Studio, etc.)

### Passos

1. **Clone o repositório**

   ```bash
   git clone <url-do-repositorio>
   cd 02-Flutter
   ```

2. **Instale as dependências**

   ```bash
   flutter pub get
   ```

3. **Execute o projeto**

   ```bash
   flutter run
   ```

4. **Para web (opcional)**
   ```bash
   flutter run -d chrome
   ```

## 📱 Funcionalidades

- **Interface Responsiva**: Adapta-se a diferentes tamanhos de tela
- **Cards Interativos**: Visualização dos conceitos com ícones e descrições
- **Layout Complexo**: Demonstração de Row, Column e Expanded
- **Botão de Ação**: Feedback visual com SnackBar
- **Scroll Suave**: Navegação fluida pelo conteúdo

## 🎨 Estrutura do Layout

### Cabeçalho Principal

- Container com gradiente linear azul-índigo
- Padding interno de 24px
- BorderRadius de 20px
- BoxShadow para profundidade

### Grid de Conceitos

- 2 colunas responsivas
- Espaçamento consistente entre elementos
- Cards com decoração personalizada

### Exemplo de Layout Complexo

- Row para layout horizontal
- Column para layout vertical
- Expanded para ocupar espaço disponível
- SizedBox para espaçamento controlado

### Botão de Ação

- Gradiente linear
- BorderRadius circular
- Efeitos de toque com InkWell
- Feedback visual com SnackBar

## 📚 Documentação

### Arquivos de Apresentação

- **`APRESENTACAO.md`**: Documentação completa dos conceitos
- **`SLIDES_APRESENTACAO.md`**: Script de slides para apresentações

### Código Comentado

O arquivo `lib/main.dart` contém comentários detalhados explicando:

- O propósito de cada widget
- Como os conceitos são aplicados
- Boas práticas de implementação

## 💡 Dicas de Implementação

### Consistência no Espaçamento

```dart
const EdgeInsets.all(16.0)    // Espaçamento padrão
const EdgeInsets.all(24.0)    // Espaçamento maior
const EdgeInsets.all(8.0)     // Espaçamento menor
```

### Hierarquia Visual

```dart
headlineLarge: 28px    // Títulos principais
headlineMedium: 22px   // Subtítulos
bodyLarge: 16px        // Texto do corpo
bodyMedium: 14px       // Texto secundário
```

### Decoração Padrão

```dart
decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(16.0),
  boxShadow: [
    BoxShadow(
      color: Colors.grey.withValues(alpha: 0.1),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ],
)
```

## 🎓 Próximos Passos

1. **Experimente** com diferentes valores de padding
2. **Modifique** as cores e gradientes
3. **Adicione** novos conceitos de layout
4. **Implemente** animações
5. **Teste** em diferentes dispositivos

## 📖 Recursos Adicionais

- [Documentação oficial do Flutter](https://flutter.dev/docs)
- [Widgets de Layout](https://flutter.dev/docs/development/ui/widgets/layout)
- [BoxDecoration](https://api.flutter.dev/flutter/painting/BoxDecoration-class.html)
- [EdgeInsets](https://api.flutter.dev/flutter/painting/EdgeInsets-class.html)

## 🤝 Contribuição

Este projeto é uma demonstração educacional. Sinta-se à vontade para:

- Fazer fork e experimentar
- Adicionar novos conceitos
- Melhorar a documentação
- Compartilhar feedback

## 📄 Licença

Este projeto está sob licença MIT. Veja o arquivo LICENSE para mais detalhes.

---

**🎉 Desenvolvido com ❤️ para a comunidade Flutter!**
