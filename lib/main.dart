import 'package:flutter/material.dart';

import 'data.dart' as data;
import 'hero.dart';
import 'sections.dart';
import 'ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: '${data.name} | Portfolio',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: teal),
      scaffoldBackgroundColor: paper,
      fontFamily: 'Body',
    ),
    home: const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  static const _names = ['About', 'Experience', 'Education', 'Skills', 'Projects', 'Contact'];
  final _keys = List.generate(_names.length, (_) => GlobalKey());
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _goTo(int i) {
    final target = _keys[i].currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);
  }

  void _top() => _scroll.animateTo(0, duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      const About(),
      const Timeline('Experience', 'Work', 'Internship and service', data.experience),
      const Timeline('Education', 'Study', 'University and languages', data.education),
      const Skills(),
      const Projects(),
      Contact(onTop: _top),
    ];

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Stack(
              children: [
                const Positioned.fill(
                  child: RepaintBoundary(child: CustomPaint(painter: Contours(), isComplex: true)),
                ),
                Column(
                  children: [
                    Center(child: Hero0(onProjects: () => _goTo(4))),
                    for (var i = 0; i < sections.length; i++)
                      RepaintBoundary(key: _keys[i], child: sections[i]),
                  ],
                ),
              ],
            ),
          ),
          Positioned(top: 0, left: 0, right: 0, child: SafeArea(child: _navBar(context))),
        ],
      ),
    );
  }

  Widget _navBar(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 940;
    Widget pill(Widget child) => DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [BoxShadow(color: Color(0x1F0B1026), blurRadius: 22, offset: Offset(0, 8))],
      ),
      child: Frosted(
        radius: 40,
        blur: true,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: child,
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          pill(
            TextButton(
              onPressed: _top,
              child: Text(data.name.toUpperCase(), style: display(22)),
            ),
          ),
          if (wide)
            pill(
              Row(
                children: [
                  for (var i = 0; i < _names.length - 1; i++)
                    TextButton(
                      onPressed: () => _goTo(i),
                      child: Text(_names[i], style: body(14)),
                    ),
                ],
              ),
            ),
          pill(
            wide
                ? FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: ink),
                    onPressed: () => _goTo(_names.length - 1),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Contact', style: body(13, color: Colors.white, weight: 600)),
                        const SizedBox(width: 6),
                        const Icon(Icons.north_east, size: 14, color: Colors.white),
                      ],
                    ),
                  )
                : PopupMenuButton<int>(
                    icon: const Icon(Icons.menu, color: ink),
                    tooltip: 'Menu',
                    onSelected: _goTo,
                    itemBuilder: (context) => [
                      for (var i = 0; i < _names.length; i++)
                        PopupMenuItem(
                          value: i,
                          child: Text(_names[i], style: body(14)),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
