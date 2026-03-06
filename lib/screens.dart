// lib/screens.dart
import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'data.dart';
import 'widgets.dart';

// ================= INTRO =================
class IntroScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  const IntroScreen({super.key, required this.onThemeChanged});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) Navigator.pushReplacement(context, createSlideTransitionRoute(SelectModeScreen(onThemeChanged: widget.onThemeChanged)));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const VideoBackgroundWidget(videoPath: "assets/videos/intro.mp4", autoPlayAndLoop: false),
          Center(child: AppearZoom(duration: const Duration(seconds: 2), child: const Text("Cargando...", style: TextStyle(color: Colors.white54, fontSize: 18)))),
        ],
      ),
    );
  }
}

// ================= MENÚ PRINCIPAL =================
class SelectModeScreen extends StatelessWidget {
  final VoidCallback onThemeChanged;
  const SelectModeScreen({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const VideoBackgroundWidget(videoPath: "assets/videos/intro2.mp4"),
          Container(color: Colors.black.withOpacity(0.65)),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: IconButton(
                      icon: const Icon(Icons.brightness_4_rounded, color: Colors.white, size: 35),
                      onPressed: onThemeChanged,
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: AppearZoom(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("JUEGO DEL IMPOSTOR", textAlign: TextAlign.center, style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.0, shadows: [BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, 5))])),
                            const SizedBox(height: 50),
                            AnimatedGameButton(
                              text: "Modo Clásico", icon: Icons.sports_soccer,
                              gradient: const LinearGradient(colors: [Color(0xFF0096B4), Color(0xFF006D94)]),
                              onPressed: () => Navigator.push(context, createScaleTransitionRoute(const ConfigScreen(isLegendsMode: false))),
                            ),
                            const SizedBox(height: 25),
                            AnimatedGameButton(
                              text: "Modo Leyendas", icon: Icons.military_tech,
                              gradient: const LinearGradient(colors: [Color(0xFFD9A628), Color(0xFFD25B28)]),
                              onPressed: () => Navigator.push(context, createScaleTransitionRoute(const ConfigScreen(isLegendsMode: true))),
                            ),
                            const SizedBox(height: 25),
                            // NUEVO MODO PERSONALIZADO
                            AnimatedGameButton(
                              text: "Modo Personalizado", icon: Icons.draw_rounded,
                              gradient: const LinearGradient(colors: [Color(0xFF8A2387), Color(0xFFE94057)]),
                              onPressed: () => Navigator.push(context, createSlideTransitionRoute(const CustomWordsScreen())),
                            ),
                            const SizedBox(height: 50),
                            AnimatedGameButton(
                              text: "Salir", icon: Icons.exit_to_app,
                              gradient: const LinearGradient(colors: [Color(0xFFD0204A), Color(0xFFD02A0A)]),
                              onPressed: () => exit(0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= SALA PERSONALIZADA =================
class CustomWordsScreen extends StatefulWidget {
  const CustomWordsScreen({super.key});
  @override
  State<CustomWordsScreen> createState() => _CustomWordsScreenState();
}

class _CustomWordsScreenState extends State<CustomWordsScreen> {
  final TextEditingController _wordController = TextEditingController();
  final List<String> _customWords = [];
  final FocusNode _focusNode = FocusNode();

  void _addWord() {
    final text = _wordController.text.trim();
    if (text.isNotEmpty && !_customWords.contains(text)) {
      setState(() => _customWords.insert(0, text));
      _wordController.clear();
      _focusNode.requestFocus();
    }
  }

  void _goToConfig() {
    if (_customWords.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('¡Agrega al menos 3 palabras/nombres para jugar!', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ));
      return;
    }
    Navigator.push(context, createScaleTransitionRoute(ConfigScreen(isCustomMode: true, customWordsList: _customWords)));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: const Text("Sala Personalizada", style: TextStyle(fontWeight: FontWeight.w900))),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: isDark ? [const Color(0xFF141E30), const Color(0xFF243B55)] : [const Color(0xFFE0EAFC), const Color(0xFFCFDEF3)]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(color: isDark ? Colors.black45 : Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))]),
                        child: TextField(
                          controller: _wordController, focusNode: _focusNode, textInputAction: TextInputAction.done, onSubmitted: (_) => _addWord(),
                          style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontWeight: FontWeight.bold),
                          decoration: InputDecoration(hintText: "Ej: perrako22, nodussolarium...", hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: _addWord,
                      child: Container(
                        width: 55, height: 55, margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF00C9FF), Color(0xFF92FE9D)]), borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Color(0xFF0083B0), offset: Offset(0, 6))]),
                        child: const Icon(Icons.add_rounded, color: Colors.white, size: 35),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: Container(
                    width: double.infinity, padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03), borderRadius: BorderRadius.circular(25), border: Border.all(color: isDark ? Colors.white12 : Colors.black12)),
                    child: _customWords.isEmpty
                        ? Center(child: Text("Nadie en la sala todavía...\n¡Agrega nombres!", textAlign: TextAlign.center, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54, fontSize: 16)))
                        : SingleChildScrollView(
                            child: Wrap(
                              spacing: 10, runSpacing: 10,
                              children: _customWords.map((word) => AppearZoom(
                                duration: const Duration(milliseconds: 300),
                                child: Container(
                                  padding: const EdgeInsets.only(left: 16, right: 8, top: 8, bottom: 8), margin: const EdgeInsets.only(bottom: 4),
                                  decoration: BoxDecoration(color: isDark ? const Color(0xFF6A11CB) : const Color(0xFF2575FC), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: isDark ? const Color(0xFF2575FC).withOpacity(0.5) : const Color(0xFF0044C4), offset: const Offset(0, 4))]),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(word, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                                      const SizedBox(width: 8),
                                      GestureDetector(onTap: () => setState(() => _customWords.remove(word)), child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle), child: const Icon(Icons.close_rounded, color: Colors.white, size: 16)))
                                    ],
                                  ),
                                ),
                              )).toList(),
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                AnimatedGameButton(expanded: true, text: "CONTINUAR (${_customWords.length})", icon: Icons.check_circle_outline_rounded, gradient: const LinearGradient(colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)]), onPressed: _goToConfig),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= CONFIGURACIÓN =================
class ConfigScreen extends StatefulWidget {
  final bool isLegendsMode;
  final bool isCustomMode;
  final List<String>? customWordsList;

  const ConfigScreen({super.key, this.isLegendsMode = false, this.isCustomMode = false, this.customWordsList});

  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen> {
  late int _players;
  int _impostors = 1;
  String _difficulty = "Fácil";

  @override
  void initState() {
    super.initState();
    _players = widget.isCustomMode ? widget.customWordsList!.length : 3;
  }

  void _startGame() {
    if (_players <= _impostors) return;
    Navigator.push(context, createSlideTransitionRoute(
        GameScreen(players: _players, impostors: _impostors, difficulty: _difficulty, isLegendsMode: widget.isLegendsMode, isCustomMode: widget.isCustomMode, customWordsList: widget.customWordsList),
    ));
  }

  Widget _buildCounter({required String label, required IconData icon, required int value, required VoidCallback onDec, required VoidCallback onInc}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8))),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03), borderRadius: BorderRadius.circular(20), border: Border.all(color: isDark ? Colors.white24 : Colors.black12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
              Row(
                children: [
                  Container(decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.2), shape: BoxShape.circle), child: IconButton(icon: const Icon(Icons.remove, color: Colors.redAccent), onPressed: onDec)),
                  const SizedBox(width: 20),
                  Text('$value', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 20),
                  Container(decoration: BoxDecoration(color: Colors.greenAccent.withOpacity(0.2), shape: BoxShape.circle), child: IconButton(icon: const Icon(Icons.add, color: Colors.green), onPressed: onInc)),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = widget.isCustomMode ? [const Color(0xFF8A2387), const Color(0xFFE94057)]
        : widget.isLegendsMode ? [const Color(0xFFF37335), const Color(0xFFFDC830)] : [const Color(0xFF0083B0), const Color(0xFF00B4DB)];
    final title = widget.isCustomMode ? "Partida Personalizada" : widget.isLegendsMode ? "Modo Leyendas" : "Juego del Impostor";
    final int minPlayers = widget.isCustomMode ? 3 : 3;
    final int maxPlayers = widget.isCustomMode ? widget.customWordsList!.length : 15;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.white)),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: AppearZoom(
              child: Card(
                elevation: 20, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(title, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary), textAlign: TextAlign.center),
                      const SizedBox(height: 35),
                      _buildCounter(
                        label: "Número de Jugadores", icon: Icons.group_rounded, value: _players,
                        onDec: () { if (_players > minPlayers) setState(() { _players--; if (_impostors >= _players) _impostors = _players - 1; }); },
                        onInc: () { if (_players < maxPlayers) setState(() => _players++); },
                      ),
                      const SizedBox(height: 20),
                      _buildCounter(
                        label: "Número de Impostores", icon: Icons.warning_rounded, value: _impostors,
                        onDec: () { if (_impostors > 1) setState(() => _impostors--); },
                        onInc: () { if (_impostors < _players - 1) setState(() => _impostors++); },
                      ),
                      if (!widget.isCustomMode) ...[
                        const SizedBox(height: 25),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Dificultad", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8))),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: ["Fácil", "Medio", "Difícil"].map((d) => ChoiceChip(
                                label: Text(d, style: TextStyle(fontWeight: FontWeight.bold, color: _difficulty == d ? Colors.white : Theme.of(context).colorScheme.onSurface)),
                                selected: _difficulty == d, selectedColor: Theme.of(context).colorScheme.primary,
                                onSelected: (val) { if (val) setState(() => _difficulty = d); },
                              )).toList(),
                            )
                          ],
                        )
                      ],
                      const SizedBox(height: 40),
                      AnimatedGameButton(text: "INICIAR JUEGO", gradient: const LinearGradient(colors: [Color(0xFF11998e), Color(0xFF38ef7d)]), icon: Icons.play_arrow_rounded, onPressed: _startGame),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= PANTALLA DE JUEGO =================
class GameScreen extends StatefulWidget {
  final int players;
  final int impostors;
  final String difficulty;
  final bool isLegendsMode;
  final bool isCustomMode;
  final List<String>? customWordsList;

  const GameScreen({super.key, required this.players, required this.impostors, required this.difficulty, required this.isLegendsMode, required this.isCustomMode, this.customWordsList});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<PlayerRole> playerRoles;
  int currentPlayer = 1;
  bool showRole = false;

  @override
  void initState() {
    super.initState();
    _assignRoles();
  }

  void _assignRoles() {
    final rand = Random();
    String chosenPlayerName = "";
    String prefix = widget.isCustomMode ? "La palabra secreta es:" : "El futbolista es:";

    if (widget.isCustomMode) {
      List<String> availableNames = List.from(widget.customWordsList!);
      availableNames.shuffle(rand);
      chosenPlayerName = availableNames.first;
    } else {
      Map<String, List<String>> db = widget.isLegendsMode ? legendPlayers : classicPlayers;
      List<String> playerList = List<String>.from(db[widget.difficulty]!);
      playerList.shuffle(rand);
      chosenPlayerName = playerList.first;
    }

    final impostorIndices = <int>{};
    while (impostorIndices.length < widget.impostors) impostorIndices.add(rand.nextInt(widget.players));

    playerRoles = List.generate(widget.players, (i) {
      bool isImp = impostorIndices.contains(i);
      return PlayerRole(isImpostor: isImp, roleName: isImp ? "IMPOSTOR" : chosenPlayerName, prefix: isImp ? "Cuidado..." : prefix);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const VideoBackgroundWidget(videoPath: "assets/videos/intro3.mp4"),
          Container(color: Colors.black.withOpacity(0.75)),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: AppearZoom(
                child: Card(
                  elevation: 20, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Jugador $currentPlayer de ${widget.players}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                        const SizedBox(height: 30),
                        if (!showRole)
                          AnimatedGameButton(expanded: true, text: "TOCA PARA VER ROL", gradient: const LinearGradient(colors: [Color(0xFF3a7bd5), Color(0xFF3a6073)]), icon: Icons.remove_red_eye, onPressed: () => setState(() => showRole = true))
                        else ...[
                          AppearZoom(child: Column(
                            children: [
                              Text(playerRoles[currentPlayer - 1].prefix, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey)),
                              const SizedBox(height: 15),
                              Text(playerRoles[currentPlayer - 1].roleName, textAlign: TextAlign.center, style: TextStyle(fontSize: playerRoles[currentPlayer - 1].isImpostor ? 48 : 34, fontWeight: FontWeight.w900, color: playerRoles[currentPlayer - 1].isImpostor ? Colors.redAccent : Theme.of(context).colorScheme.primary, letterSpacing: playerRoles[currentPlayer - 1].isImpostor ? 2.0 : 0)),
                            ],
                          )),
                          const SizedBox(height: 40),
                          AnimatedGameButton(
                            expanded: true, text: currentPlayer < widget.players ? "Siguiente Jugador" : "¡Ir al Debate!",
                            gradient: const LinearGradient(colors: [Color(0xFF11998e), Color(0xFF38ef7d)]),
                            icon: currentPlayer < widget.players ? Icons.arrow_forward_rounded : Icons.gavel_rounded,
                            onPressed: () {
                              if (currentPlayer < widget.players) { setState(() { currentPlayer++; showRole = false; }); } 
                              else { Navigator.pushReplacement(context, createSlideTransitionRoute(DebateScreen(players: widget.players))); }
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PANTALLA DE DEBATE =================
class DebateScreen extends StatefulWidget {
  final int players;
  const DebateScreen({super.key, required this.players});

  @override
  State<DebateScreen> createState() => _DebateScreenState();
}

class _DebateScreenState extends State<DebateScreen> {
  late int startingPlayer;
  late String direction;

  @override
  void initState() {
    super.initState();
    final rand = Random();
    startingPlayer = rand.nextInt(widget.players) + 1;
    direction = rand.nextBool() ? "Derecha ➡️" : "⬅️ Izquierda";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const VideoBackgroundWidget(videoPath: "assets/videos/final.mp4", autoPlayAndLoop: false),
          Container(color: Colors.black.withOpacity(0.65)),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: AppearZoom(
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), elevation: 20,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("¡A DEBATIR! 🗣️", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.redAccent)),
                        const SizedBox(height: 30),
                        Text("Empieza el Jugador:", style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onSurface)),
                        Text("$startingPlayer", style: TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary)),
                        const SizedBox(height: 20),
                        Text("Dirección:", style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.onSurface)),
                        Text(direction, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.secondary)),
                        const SizedBox(height: 40),
                        AnimatedGameButton(expanded: true, text: "Terminar y Volver", gradient: const LinearGradient(colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)]), icon: Icons.home_rounded, onPressed: () => Navigator.popUntil(context, (route) => route.isFirst)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}