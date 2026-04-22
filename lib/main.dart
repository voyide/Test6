import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_math_fork/flutter_math.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Renderer Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const RendererScreen(),
    );
  }
}

class RendererScreen extends StatelessWidget {
  const RendererScreen({super.key});

  final String markdownData = """
# Markdown Render Test
This verifies standard **Markdown** components.
* Bullet point 1
* Bullet point 2

> Blockquote test to ensure padding and rendering do not overflow.
""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rendering Engine Tests')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('Markdown Rendering:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: MarkdownBody(data: markdownData),
          ),
          const SizedBox(height: 24),
          const Text('LaTeX / Math Rendering (Quadratic):', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: Math.tex(
              r'\frac{-b \pm \sqrt{b^2 - 4ac}}{2a}',
              mathStyle: MathStyle.display,
              textStyle: const TextStyle(fontSize: 22),
            ),
          ),
          const SizedBox(height: 24),
          const Text('LaTeX / Math Rendering (Integral):', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: Math.tex(
              r'\int_{-\infty}^{\infty} e^{-x^2} dx = \sqrt{\pi}',
              mathStyle: MathStyle.display,
              textStyle: const TextStyle(fontSize: 22),
            ),
          ),
        ],
      ),
    );
  }
}
