// lib/widgets.dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// Observador global para pausar videos al cambiar de pantalla
final RouteObserver<PageRoute> globalRouteObserver = RouteObserver<PageRoute>();

// Transiciones globales
Route createSlideTransitionRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeOutCubic;
      return SlideTransition(
          position: animation.drive(Tween(begin: begin, end: end).chain(CurveTween(curve: curve))), 
          child: child
      );
    },
  );
}

Route createScaleTransitionRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return ScaleTransition(
          scale: animation.drive(Tween(begin: 0.9, end: 1.0).chain(CurveTween(curve: Curves.easeOutCubic))), 
          child: child
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
  );
}

// Widget de Fondo de Video
class VideoBackgroundWidget extends StatefulWidget {
  final String videoPath;
  final bool autoPlayAndLoop;

  const VideoBackgroundWidget({Key? key, required this.videoPath, this.autoPlayAndLoop = true}) : super(key: key);

  @override
  _VideoBackgroundWidgetState createState() => _VideoBackgroundWidgetState();
}

class _VideoBackgroundWidgetState extends State<VideoBackgroundWidget> with RouteAware, WidgetsBindingObserver {
  late VideoPlayerController _controller;
  bool _isPlayingBeforeNav = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        if (!mounted) return;
        _controller.setVolume(0.0);
        
        // --- ESTA ES LA PARTE CLAVE QUE FALTABA ---
        // Forzamos un setState cuando el video ya sabe su tamaño para que se dibuje
        setState(() {}); 

        if (widget.autoPlayAndLoop) {
          _controller.setLooping(true);
          _controller.play();
        } else {
          _controller.pause();
        }
      }).catchError((error) {
         // --- ESTO TE AYUDARÁ A VER SI EL VIDEO ESTÁ CORRUPTO ---
         print("Error al cargar el video ${widget.videoPath}: $error");
      });
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    globalRouteObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    globalRouteObserver.unsubscribe(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _controller.pause();
    } else if (state == AppLifecycleState.resumed && widget.autoPlayAndLoop) {
      _controller.play();
    }
  }

  @override
  void didPushNext() {
    _isPlayingBeforeNav = _controller.value.isPlaying;
    _controller.pause();
  }

  @override
  void didPopNext() {
    if (_isPlayingBeforeNav && widget.autoPlayAndLoop) {
      _controller.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.value.isInitialized) {
      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
              width: _controller.value.size.width, 
              height: _controller.value.size.height, 
              child: VideoPlayer(_controller)
          ),
        ),
      );
    } else {
      return Container(color: Colors.black);
    }
  }
}

// Botón Animado
class AnimatedGameButton extends StatefulWidget {
  final String text;
  final Color? color;
  final LinearGradient? gradient;
  final Future<void> Function()? onAsyncPressed;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double minWidth;
  final double height;
  final bool expanded;

  const AnimatedGameButton({
    super.key, required this.text, this.color, this.gradient, this.onAsyncPressed,
    this.onPressed, this.icon, this.minWidth = 250, this.height = 65, this.expanded = false,
  });

  @override
  State<AnimatedGameButton> createState() => _AnimatedGameButtonState();
}

class _AnimatedGameButtonState extends State<AnimatedGameButton> {
  bool _isPressed = false;

  Color _getDarkerColor(Color base) {
    var hsl = HSLColor.fromColor(base);
    return hsl.withLightness((hsl.lightness - 0.2).clamp(0.0, 1.0)).toColor();
  }

  Future<void> _handleTap() async {
    widget.onPressed?.call();
    if (widget.onAsyncPressed != null) await widget.onAsyncPressed!();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.gradient?.colors.first ?? widget.color ?? Colors.blue;
    final bottomColor = _getDarkerColor(baseColor);
    final pushDistance = 6.0;

    final buttonContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.icon != null) Icon(widget.icon, color: Colors.white, size: 28),
          if (widget.icon != null) const SizedBox(width: 10),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.text,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.0),
              ),
            ),
          ),
        ],
      ),
    );

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _handleTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 70),
        curve: Curves.easeInOut,
        width: widget.expanded ? double.infinity : widget.minWidth,
        height: widget.height + pushDistance,
        margin: EdgeInsets.only(top: _isPressed ? pushDistance : 0.0),
        decoration: BoxDecoration(
          color: bottomColor,
          borderRadius: BorderRadius.circular(22),
          boxShadow: _isPressed ? [] : [
            BoxShadow(color: bottomColor.withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 6))
          ]
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 70),
              top: _isPressed ? pushDistance : 0,
              left: 0, right: 0, bottom: _isPressed ? 0 : pushDistance,
              child: Container(
                decoration: BoxDecoration(
                  color: widget.gradient == null ? baseColor : null,
                  gradient: widget.gradient,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(child: buttonContent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Animación de aparición
class AppearZoom extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double beginScale;

  const AppearZoom({super.key, required this.child, this.duration = const Duration(milliseconds: 400), this.beginScale = 0.85});

  @override
  State<AppearZoom> createState() => _AppearZoomState();
}

class _AppearZoomState extends State<AppearZoom> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scale = Tween<double>(begin: widget.beginScale, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(scale: _scale, child: widget.child);
}