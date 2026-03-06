// lib/main.dart
import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'widgets.dart'; // Importa tus herramientas globales
import 'screens.dart'; // Importa las pantallas del juego

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ImpostorGame());
}

class ImpostorGame extends StatefulWidget {
  const ImpostorGame({super.key});

  @override
  _ImpostorGameState createState() => _ImpostorGameState();
}

class _ImpostorGameState extends State<ImpostorGame> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Juego del Impostor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, brightness: Brightness.light, useMaterial3: true, fontFamily: 'Roboto'),
      darkTheme: ThemeData(colorSchemeSeed: Colors.teal, brightness: Brightness.dark, useMaterial3: true, fontFamily: 'Roboto'),
      themeMode: _themeMode,
      navigatorObservers: [globalRouteObserver], // Funciona perfecto porque viene de widgets.dart
      home: IntroScreen(onThemeChanged: _toggleTheme),
    );
  }
}

class IntroScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  const IntroScreen({super.key, required this.onThemeChanged});

  @override
  _IntroScreenState createState() => _IntroScreenState();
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

class AnimatedDrawerBackground extends StatefulWidget {
  final bool isDark;
  const AnimatedDrawerBackground({super.key, required this.isDark});

  @override
  _AnimatedDrawerBackgroundState createState() => _AnimatedDrawerBackgroundState();
}

class _AnimatedDrawerBackgroundState extends State<AnimatedDrawerBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat(reverse: true);
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: [
            Container(color: widget.isDark ? const Color(0xFF0F2027) : const Color(0xFFE0EAFC)),
            Positioned(
              top: -100 + (_controller.value * 50), left: -50,
              child: Container(width: 300, height: 300, decoration: BoxDecoration(shape: BoxShape.circle, color: (widget.isDark ? Colors.tealAccent : Colors.blue).withOpacity(0.3))),
            ),
            Positioned(
              bottom: -50 - (_controller.value * 50), right: -50,
              child: Container(width: 250, height: 250, decoration: BoxDecoration(shape: BoxShape.circle, color: (widget.isDark ? Colors.purpleAccent : Colors.cyanAccent).withOpacity(0.3))),
            ),
            BackdropFilter(filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60), child: Container(color: Colors.transparent)),
          ],
        );
      },
    );
  }
}

class SelectModeScreen extends StatelessWidget {
  final VoidCallback onThemeChanged;
  const SelectModeScreen({super.key, required this.onThemeChanged});

  void _goToConfig(BuildContext context, {bool legends = false, bool special = false}) {
    Navigator.push(context, createScaleTransitionRoute(ConfigScreen(isLegendsMode: legends, isSpecialMode: special)));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      endDrawer: Drawer(
        width: MediaQuery.of(context).size.width * 0.85,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.horizontal(left: Radius.circular(40))),
        child: ClipRRect(
          borderRadius: const BorderRadius.horizontal(left: Radius.circular(40)),
          child: Stack(
            children: [
              AnimatedDrawerBackground(isDark: isDark),
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(top: 70, bottom: 40, left: 30),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.black26 : Colors.white24,
                      border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.2))),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.tealAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                          child: const Icon(Icons.sports_esports, color: Colors.tealAccent, size: 40),
                        ),
                        const SizedBox(height: 20),
                        Text('Juego del Impostor', style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 26, fontWeight: FontWeight.w900)),
                        const Text('Versión Premium v2.0', style: TextStyle(color: Colors.grey, fontSize: 14)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: onThemeChanged,
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(color: isDark ? Colors.amber.withOpacity(0.2) : Colors.indigo.withOpacity(0.2), borderRadius: BorderRadius.circular(15)),
                                      child: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: isDark ? Colors.amber : Colors.indigo),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(child: Text(isDark ? "Modo Claro" : "Modo Oscuro", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
                                    Icon(Icons.sync_rounded, color: isDark ? Colors.white54 : Colors.black54),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Theme(
                            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
                              ),
                              child: ExpansionTile(
                                iconColor: Colors.blueAccent,
                                collapsedIconColor: Colors.blueAccent,
                                leading: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(color: Colors.blue.withOpacity(0.2), borderRadius: BorderRadius.circular(15)),
                                  child: const Icon(Icons.menu_book_rounded, color: Colors.blue),
                                ),
                                title: const Text("Reglas del Juego", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                                    child: Text(
                                      "1️⃣ Cada jugador debe ver su pantalla en secreto.\n\n"
                                      "2️⃣ En su turno, cada jugador dirá UNA sola palabra relacionada con el personaje.\n\n"
                                      "3️⃣ El Impostor debe adivinar quién es el personaje y camuflarse.\n\n"
                                      "4️⃣ Al final de la ronda, todos votan a quién eliminar.",
                                      style: TextStyle(fontSize: 15, height: 1.5, color: isDark ? Colors.white70 : Colors.black87),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Text("Hecho para noches divertidas 🍻", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const VideoBackgroundWidget(videoPath: "assets/videos/intro2.mp4"),
          Container(color: Colors.black.withOpacity(0.65)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Builder(
                    builder: (ctx) => IconButton(
                      icon: const Icon(Icons.menu_open_rounded, color: Colors.white, size: 45),
                      onPressed: () => Scaffold.of(ctx).openEndDrawer(),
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
                            const Text("Modos de Juego", textAlign: TextAlign.center, style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.0, shadows: [BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, 5))])),
                            const SizedBox(height: 50),
                            AnimatedGameButton(
                              text: "Modo Clásico", icon: Icons.sports_soccer,
                              gradient: const LinearGradient(colors: [Color(0xFF0096B4), Color(0xFF006D94)]),
                              onPressed: () => _goToConfig(context, legends: false),
                            ),
                            const SizedBox(height: 25),
                            AnimatedGameButton(
                              text: "Modo Leyendas", icon: Icons.military_tech,
                              gradient: const LinearGradient(colors: [Color(0xFFD9A628), Color(0xFFD25B28)]),
                              onPressed: () => _goToConfig(context, legends: true),
                            ),
                            const SizedBox(height: 25),
                            AnimatedGameButton(
                              text: "Modo Especial", icon: Icons.star,
                              gradient: const LinearGradient(colors: [Color(0xFF7524BD), Color(0xFF3B00B4)]),
                              onPressed: () => _goToConfig(context, special: true),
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