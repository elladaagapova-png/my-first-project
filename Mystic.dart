import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const NewYearOracleApp());

class NewYearOracleApp extends StatelessWidget {
  const NewYearOracleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Оракул 2027',
      theme: ThemeData.dark(useMaterial3: true),
      home: const Oracle2027Screen(),
    );
  }
}

class Oracle2027Screen extends StatefulWidget {
  const Oracle2027Screen({super.key});
  @override
  State<Oracle2027Screen> createState() => _Oracle2027ScreenState();
}

class _Oracle2027ScreenState extends State<Oracle2027Screen>
    with TickerProviderStateMixin {
  final List<String> _predictions = [
    '2027 год принесёт тебе\nпутешествие мечты к морю или в горы!',
    'В 2027 году тебя ждёт\nкрутой карьерный взлёт и рост дохода.',
    'Этот год подарит встречу,\nкоторая изменит всё к лучшему.',
    'В 2027 году исполнится желание,\nкоторое ты загадывал уже давно.',
    'Тебя ждёт год ярких идей,\nвдохновения и больших побед!',
    'В 2027 году удача будет\nна твоей стороне в любых начинаниях.',
    'Год подарит много уютных вечеров,\nтепла и новых верных друзей.',
    'В 2027 ты откроешь в себе\nновый талант и покоришь всех!',
  ];

  final _random = Random();
  String? _result;
  double _progress = 0.0;
  bool _rubbing = false;
  late final _floatCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  late final _snowCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 10))..repeat();
  final _flakes = List.generate(30, (_) => [Random().nextDouble(), Random().nextDouble(), Random().nextDouble() * 2 + 1]);

  @override
  void dispose() {
    _floatCtrl.dispose();
    _snowCtrl.dispose();
    super.dispose();
  }

  void _onRub(DragUpdateDetails d) {
    if (_result != null) return;
    setState(() {
      _rubbing = true;
      _progress += d.delta.distance * 0.005;
      if (_progress >= 1.0) {
        _progress = 1.0;
        _rubbing = false;
        _result = _predictions[_random.nextInt(_predictions.length)];
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final done = _result != null;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0D1333), Color(0xFF1E1B4B), Color(0xFF311042)],
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _snowCtrl,
            builder: (_, __) {
              for (var f in _flakes) {
                f[1] = (f[1] + 0.002) % 1.0;
              }
              return CustomPaint(size: Size.infinite, painter: _SnowPainter(_flakes));
            },
          ),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.amber.withOpacity(0.4)),
                    ),
                    child: const Text('✨ ПРЕДСКАЗАНИЯ НА 2027 ГОД ✨',
                        style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 12),
                  AnimatedBuilder(
                    animation: _floatCtrl,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(0, -sin(_floatCtrl.value * pi) * 8),
                      child: Transform.rotate(
                        angle: _rubbing ? sin(_floatCtrl.value * pi * 6) * 0.12 : 0,
                        child: child,
                      ),
                    ),
                    child: SizedBox(
                      width: 100,
                      height: 100,
                      child: CustomPaint(painter: _CatPainter(_rubbing, done)),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white12,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      done ? 'Звёзды открыли мне твой 2027 год!' : (_rubbing ? 'Магия заряжается... Три ещё!' : 'Потри шар, чтобы заглянуть в 2027'),
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ),
                  GestureDetector(
                    onPanUpdate: _onRub,
                    onPanEnd: (_) => setState(() => _rubbing = false),
                    child: AnimatedScale(
                      scale: _rubbing ? 1.05 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 276,
                            height: 276,
                            child: CircularProgressIndicator(
                              value: _progress,
                              strokeWidth: 5,
                              backgroundColor: Colors.white10,
                              valueColor: AlwaysStoppedAnimation(done ? Colors.amberAccent : Colors.cyanAccent),
                            ),
                          ),
                          Container(
                            width: 256,
                            height: 256,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                center: const Alignment(-0.35, -0.35),
                                colors: done
                                    ? [const Color(0xFFFFD54F), const Color(0xFF5E35B1), const Color(0xFF1A103C)]
                                    : [const Color(0xFF4DD0E1), const Color(0xFF3949AB), const Color(0xFF0D0B26)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: (done ? Colors.amber : Colors.cyanAccent).withOpacity(0.35),
                                  blurRadius: 24,
                                  spreadRadius: _rubbing ? 8 : 2,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 186,
                            height: 186,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF0B0920).withOpacity(0.8),
                              border: Border.all(color: done ? Colors.amberAccent : Colors.white24),
                            ),
                            child: Center(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                child: done
                                    ? Text(_result!, key: const ValueKey(1), textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600, color: Colors.amberAccent))
                                    : Column(
                                        key: const ValueKey(2),
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.touch_app_rounded, color: Colors.cyanAccent, size: 32),
                                          const SizedBox(height: 6),
                                          Text(_progress > 0 ? 'Заряд: ${(_progress * 100).toInt()}%' : 'Поводи по шару\nпальцем',
                                              textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 130,
                    height: 14,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(colors: [Color(0xFF8D6E63), Color(0xFFFFD54F), Color(0xFF8D6E63)]),
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (done)
                    FilledButton.icon(
                      onPressed: () => setState(() { _result = null; _progress = 0.0; }),
                      icon: const Icon(Icons.auto_fix_high_rounded),
                      label: const Text('Очистить шар и погадать снова'),
                      style: FilledButton.styleFrom(backgroundColor: Colors.amberAccent, foregroundColor: Colors.black),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CatPainter extends CustomPainter {
  final bool excited, done;
  _CatPainter(this.excited, this.done);
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2 + 12);
    canvas.drawCircle(c, 38, Paint()..color = (done ? Colors.amber : Colors.cyanAccent).withOpacity(0.25)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14));
    final fur = Paint()..color = const Color(0xFF262254);
    canvas.drawCircle(c, 30, fur);
    canvas.drawPath(Path()..moveTo(c.dx - 26, c.dy - 10)..lineTo(c.dx - 30, c.dy - 36)..lineTo(c.dx - 8, c.dy - 24)..close(), fur);
    canvas.drawPath(Path()..moveTo(c.dx + 26, c.dy - 10)..lineTo(c.dx + 30, c.dy - 36)..lineTo(c.dx + 8, c.dy - 24)..close(), fur);
    canvas.drawPath(Path()..moveTo(c.dx - 18, c.dy - 24)..lineTo(c.dx + 4, c.dy - 58)..lineTo(c.dx + 18, c.dy - 24)..close(), Paint()..color = const Color(0xFF5E35B1));
    canvas.drawCircle(Offset(c.dx + 1, c.dy - 39), 3.5, Paint()..color = Colors.amberAccent);
    final eye = Paint()..color = done ? Colors.amberAccent : Colors.cyanAccent;
    canvas.drawCircle(Offset(c.dx - 10, c.dy - 3), excited ? 2.5 : 4.5, eye);
    canvas.drawCircle(Offset(c.dx + 10, c.dy - 3), excited ? 2.5 : 4.5, eye);
    canvas.drawCircle(Offset(c.dx, c.dy + 5), 2.5, Paint()..color = Colors.pinkAccent.shade100);
  }
  @override
  bool shouldRepaint(covariant _CatPainter old) => true;
}

class _SnowPainter extends CustomPainter {
  final List<List<double>> flakes;
  _SnowPainter(this.flakes);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withOpacity(0.45);
    for (var f in flakes) {
      canvas.drawCircle(Offset(f[0] * size.width, f[1] * size.height), f[2], p);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}
