import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MagicBallApp());
}

class MagicBallApp extends StatelessWidget {
  const MagicBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Волшебный шар сессии',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5E35B1)),
        useMaterial3: true,
      ),
      home: const MagicBallScreen(),
    );
  }
}

class MagicBallScreen extends StatefulWidget {
  const MagicBallScreen({super.key});

  @override
  State<MagicBallScreen> createState() => _MagicBallScreenState();
}

class _MagicBallScreenState extends State<MagicBallScreen> {
  final List<String> _predictions = [
    'Сдашь с первого раза\nи без лишних нервов',
    'Поставят «удовл»,\nно зачётку закроешь вовремя',
    'Будет автомат —\nглавное прийти на последнюю пару',
    'С первого раза не выйдет,\nно на пересдаче всё закроешь',
    'Придётся посидеть ночью,\nно итог тебя порадует',
    'Вытянешь единственный билет,\nкоторый успел повторить',
    'Сдашь на «хорошо»,\nхотя сам будешь сомневаться',
    'Препод задаст один вопрос\nи сразу отпустит',
    'Немного понервничаешь в очереди,\nно всё пройдёт гладко',
    'Лучше повторить теорию —\nбез неё будет непросто',
    'Сессия закроется легче,\nчем кажется сейчас',
    'Всё решится в последний момент,\nно в твою пользу',
  ];

  String _currentPrediction = 'Потри волшебный шар,\nчтобы узнать судьбу';
  final Random _random = Random();
  bool _isRubbing = false;

  void _getPrediction() {
    setState(() {
      String nextPrediction;
      do {
        nextPrediction = _predictions[_random.nextInt(_predictions.length)];
      } while (nextPrediction == _currentPrediction);
      _currentPrediction = nextPrediction;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Как пройдёт твоя сессия?',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF281C4D),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF3E5F5), // нежно-сиреневый
              Color(0xFFE8EAF6), // светло-лавандовый
              Color(0xFFE0F2F1), // мягкий мятно-голубой
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 18,
                        color: Color(0xFF5E35B1),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Давай погадаем! Потри шар',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF281C4D),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                // Сам волшебный шар с бликом и анимацией
                GestureDetector(
                  onTap: _getPrediction,
                  onPanStart: (_) => setState(() => _isRubbing = true),
                  onPanEnd: (_) {
                    setState(() => _isRubbing = false);
                    _getPrediction();
                  },
                  child: AnimatedScale(
                    scale: _isRubbing ? 1.06 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Внешняя сфера шара
                        Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const RadialGradient(
                              center: Alignment(-0.35, -0.35),
                              radius: 0.85,
                              colors: [
                                Color(0xFF9575CD),
                                Color(0xFF4527A0),
                                Color(0xFF1A103C),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF5E35B1)
                                    .withOpacity(_isRubbing ? 0.55 : 0.3),
                                blurRadius: _isRubbing ? 35 : 22,
                                spreadRadius: _isRubbing ? 6 : 1,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                        ),
                        // Стеклянный блик сверху слева
                        Positioned(
                          top: 32,
                          left: 52,
                          child: Transform.rotate(
                            angle: -0.6,
                            child: Container(
                              width: 65,
                              height: 28,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.45),
                                    Colors.white.withOpacity(0.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Внутреннее окошко с предсказанием
                        Container(
                          width: 190,
                          height: 190,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF160E33).withOpacity(0.75),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.25),
                              width: 1.5,
                            ),
                          ),
                          child: Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 350),
                              child: Text(
                                _currentPrediction,
                                key: ValueKey<String>(_currentPrediction),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Аккуратная подставка под шар
                Container(
                  width: 130,
                  height: 16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF311B92),
                        Color(0xFF673AB7),
                        Color(0xFF311B92),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                FilledButton.tonalIcon(
                  onPressed: _getPrediction,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text(
                    'Погадать ещё раз',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.85),
                    foregroundColor: const Color(0xFF311B92),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 14,
