import 'package:flutter/material.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  // Configurações do estado visual
  Color _backgroundColor = Colors.grey.shade200;
  double _containerSize = 180.0;
  IconData _moodIcon = Icons.sentiment_neutral;
  String _moodText = "Como você está se sentindo hoje?";
  String _extraMessage = "Selecione um humor abaixo para transformar a cena!";
  double _borderRadius = 20.0;
  double _opacity = 0.0;
  String _activeMood = 'none';

  void _changeMood(String mood) {
    setState(() {
      _opacity = 0.0; // Esconde o texto para reanimar depois
      _activeMood = mood;

      switch (mood) {
        case 'Feliz':
          _backgroundColor = Colors.amber.shade400;
          _containerSize = 220.0;
          _moodIcon = Icons.wb_sunny;
          _moodText = "Hoje estou feliz!";
          _extraMessage = "Que bom ver essa energia positiva! O sol está brilhando para você.";
          _borderRadius = 110.0;
          break;
        case 'Calmo':
          _backgroundColor = Colors.lightBlue.shade300;
          _containerSize = 160.0;
          _moodIcon = Icons.cloud;
          _moodText = "Momento de tranquilidade.";
          _extraMessage = "Respire fundo. Sinta a paz de uma tarde nublada e serena.";
          _borderRadius = 40.0;
          break;
        case 'Animado':
          _backgroundColor = Colors.deepOrange.shade500;
          _containerSize = 250.0;
          _moodIcon = Icons.flash_on;
          _moodText = "Energia total!";
          _extraMessage = "Raios de motivação! Você está pronto para vencer qualquer desafio.";
          _borderRadius = 12.0;
          break;
      }
    });

    // Faz a mensagem surgir suavemente após o início da animação do container
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _opacity = 1.0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Cabeçalho do App
                      Column(
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            'Mood App',
                            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Escolha seu humor e transforme o cenário!',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: Colors.grey.shade600,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),

                      // Espaço Central Animado (AnimatedContainer)
                      Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeInOutBack,
                          width: _containerSize,
                          height: _containerSize,
                          decoration: BoxDecoration(
                            color: _backgroundColor,
                            borderRadius: BorderRadius.circular(_borderRadius),
                            boxShadow: [
                              BoxShadow(
                                color: _backgroundColor.withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: 2,
                                offset: const Offset(0, 10),
                              )
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: Icon(
                                  _moodIcon,
                                  key: ValueKey(_moodIcon),
                                  size: _containerSize * 0.35,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: Text(
                                  _moodText,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Mensagem Animada (AnimatedOpacity)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 500),
                          opacity: _opacity,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _backgroundColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _backgroundColor.withOpacity(0.3)),
                            ),
                            child: Text(
                              _extraMessage,
                              style: TextStyle(
                                color: _backgroundColor == Colors.grey.shade200 
                                    ? Colors.black87 
                                    : _backgroundColor.withRed(100).withOpacity(0.9),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),

                      // Seção de Botões de Humor
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _buildMoodButton('Feliz', Icons.wb_sunny, Colors.amber),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildMoodButton('Calmo', Icons.cloud, Colors.lightBlue),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildMoodButton('Animado', Icons.flash_on, Colors.deepOrange),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Função auxiliar interna para gerar os botões rapidamente
  Widget _buildMoodButton(String label, IconData icon, Color color) {
    final bool isSelected = _activeMood == label;
    
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _changeMood(label),
        icon: Icon(icon, color: isSelected ? Colors.white : color),
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? color : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: isSelected ? 4 : 1,
          side: BorderSide(color: color.withOpacity(0.5), width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
