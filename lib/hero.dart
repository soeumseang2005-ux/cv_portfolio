import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'data.dart' as data;
import 'ui.dart';

/// Top of the page: name, portrait and three small cards.
class Hero0 extends StatelessWidget {
  const Hero0({super.key, required this.onProjects});
  final VoidCallback onProjects;

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final size = MediaQuery.sizeOf(context);
    final nameSize = wide ? (size.width * .082).clamp(72.0, 150.0) : (size.width * .19).clamp(56.0, 104.0);
    const icons = [Icons.place_outlined, Icons.school_outlined, Icons.code];

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${data.firstName}\n${data.lastName}'.toUpperCase(), style: display(nameSize)),
        const SizedBox(height: 20),
        for (var i = 0; i < data.meta.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Icon(icons[i % icons.length], size: 16, color: teal),
                const SizedBox(width: 10),
                Expanded(child: Text(data.meta[i].toUpperCase(), style: body(12, weight: 500))),
              ],
            ),
          ),
      ],
    );

    final cards = [
      _InfoCard('Currently', data.currently.$1, data.currently.$2),
      _InfoCard('Latest project', data.latest.$1, data.latest.$2, chart: true),
      Brackets(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final g in data.glance)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${g.$2}', style: display(34, color: teal)),
                  Text(g.$1, style: body(11, color: soft)),
                ],
              ),
          ],
        ),
      ),
    ];

    final button = Align(
      alignment: Alignment.centerRight,
      child: CutButton('View projects', arrow: true, line: true, onTap: onProjects),
    );

    Widget column(List<Widget> children) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final c in children) Padding(padding: const EdgeInsets.only(bottom: 14), child: c)],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        (size.width * .05).clamp(16, 72),
        100,
        (size.width * .05).clamp(16, 72),
        20,
      ),
      child: wide
          ? ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 1500, minHeight: max(0, size.height - 130)),
              child: Row(
                children: [
                  Expanded(flex: 3, child: intro),
                  const Expanded(flex: 5, child: Portrait()),
                  Expanded(flex: 2, child: column([...cards, button])),
                ],
              ),
            )
          : column([intro, const Portrait(), ...cards, button]),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.kicker, this.title, this.sub, {this.chart = false});
  final String kicker, title, sub;
  final bool chart;

  @override
  Widget build(BuildContext context) => Brackets(
    child: SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(kicker.toUpperCase(), style: body(10, color: teal, weight: 700)),
          const SizedBox(height: 4),
          Text(title, style: body(16, weight: 700)),
          Text(sub, style: body(12, color: soft)),
          if (chart)
            const SizedBox(
              height: 34,
              width: double.infinity,
              child: CustomPaint(painter: _Spark()),
            ),
        ],
      ),
    ),
  );
}

class _Spark extends CustomPainter {
  const _Spark();

  @override
  void paint(Canvas canvas, Size s) {
    final x = s.width / 120, y = s.height / 34;
    final path = Path()
      ..moveTo(0, 30 * y)
      ..cubicTo(14 * x, 14 * y, 24 * x, 6 * y, 40 * x, 9 * y)
      ..cubicTo(56 * x, 12 * y, 66 * x, 18 * y, 84 * x, 17 * y)
      ..cubicTo(102 * x, 16 * y, 108 * x, 21 * y, 120 * x, 26 * y);
    canvas.drawPath(
      path,
      Paint()
        ..color = teal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_Spark old) => false;
}

/// Move the mouse (or finger) over the picture: a small drop of liquid shows the
/// second picture and leaves a short tail. The button switches the whole picture.
class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _Drop {
  _Drop(this.at, this.born);
  final Offset at;
  final Duration born;
}

class _PortraitState extends State<Portrait> with TickerProviderStateMixin {
  static const _life = Duration(milliseconds: 650);

  late final AnimationController _wipe = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );
  late final Ticker _ticker = createTicker(_tick);
  final _drops = <_Drop>[];
  Duration _now = Duration.zero;
  Duration _base = Duration.zero;
  bool _second = false;

  @override
  void initState() {
    super.initState();
    // One wipe on load: statue first, then the photo.
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && !_second) _switch();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final name in ['a', 'b']) {
      precacheImage(AssetImage('assets/images/portrait-$name.webp'), context);
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _wipe.dispose();
    super.dispose();
  }

  void _tick(Duration elapsed) {
    setState(() {
      _now = _base + elapsed;
      _drops.removeWhere((d) => _now - d.born > _life);
    });
    if (_drops.isEmpty) {
      _base = _now;
      _ticker.stop();
    }
  }

  void _move(Offset at) {
    if (_drops.isNotEmpty && (_drops.last.at - at).distance < 6) _drops.removeLast();
    _drops.add(_Drop(at, _now));
    if (_drops.length > 24) _drops.removeAt(0);
    if (!_ticker.isActive) _ticker.start();
    setState(() {});
  }

  Widget _picture(bool b) => Image.asset(
    'assets/images/portrait-${b ? 'b' : 'a'}.webp',
    fit: BoxFit.contain,
    semanticLabel: 'Portrait',
  );

  void _switch() {
    if (_wipe.isAnimating) return;
    _wipe.forward(from: 0).then((_) {
      if (!mounted) return;
      setState(() => _second = !_second);
      _wipe.reset();
    });
  }

  Path _liquid(double radius, double grow) {
    var path = Path();
    final t = _now.inMilliseconds / 1000;
    for (var i = 0; i < _drops.length; i++) {
      final d = _drops[i];
      final age = ((_now - d.born).inMilliseconds / _life.inMilliseconds).clamp(0.0, 1.0);
      final r = radius * (1 - age * age);
      if (r < 2) continue;
      final blob = Path();
      for (var k = 0; k <= 36; k++) {
        final a = k / 36 * pi * 2;
        final wobble = 1 + .13 * sin(a * 3 + t * 6 + i) + .08 * sin(a * 5 - t * 4);
        final p = d.at + Offset(cos(a), sin(a)) * (r * wobble + grow);
        k == 0 ? blob.moveTo(p.dx, p.dy) : blob.lineTo(p.dx, p.dy);
      }
      blob.close();
      path.addPath(blob, Offset.zero);
    }
    return path;
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      RepaintBoundary(
        child: AspectRatio(
          aspectRatio: 1340 / 1240,
          child: LayoutBuilder(
            builder: (context, box) {
              final radius = box.maxWidth * .075;
              return MouseRegion(
                onHover: (e) => _move(e.localPosition),
                child: GestureDetector(
                  onTapDown: (d) => _move(d.localPosition),
                  onHorizontalDragUpdate: (d) => _move(d.localPosition),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _picture(_second),
                      if (_drops.isNotEmpty) ...[
                        ClipPath(
                          clipper: _Shape(_liquid(radius, 4)),
                          child: const ColoredBox(color: yellow),
                        ),
                        ClipPath(
                          clipper: _Shape(_liquid(radius, 0)),
                          child: ColoredBox(color: paper, child: _picture(!_second)),
                        ),
                      ],
                      AnimatedBuilder(
                        animation: _wipe,
                        builder: (context, _) {
                          if (_wipe.value == 0) return const SizedBox.shrink();
                          final v = Curves.easeInOut.transform(_wipe.value);
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              ClipPath(
                                clipper: _Wave(v, 6),
                                child: const ColoredBox(color: yellow),
                              ),
                              ClipPath(
                                clipper: _Wave(v, 0),
                                child: ColoredBox(color: paper, child: _picture(!_second)),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
      const SizedBox(height: 8),
      Hover(
        builder: (hovered) => TextButton(
          onPressed: _switch,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hovered ? teal : Colors.white,
                  border: Border.all(color: teal, width: 1.5),
                ),
                child: Icon(Icons.swap_horiz, color: hovered ? Colors.white : teal, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_second ? 'Show statue' : 'Show photo', style: body(14, weight: 700)),
                  Text('Switch portrait', style: body(11, color: soft)),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _Shape extends CustomClipper<Path> {
  const _Shape(this.path);
  final Path path;

  @override
  Path getClip(Size size) => path;

  @override
  bool shouldReclip(_Shape old) => true;
}

/// Rising wavy edge used when the picture switches.
class _Wave extends CustomClipper<Path> {
  const _Wave(this.part, this.lift);
  final double part, lift;

  @override
  Path getClip(Size s) {
    final top = s.height * (1.12 - part * 1.24) - lift;
    final path = Path()..moveTo(0, s.height);
    for (var x = 0.0; x <= s.width + 8; x += 8) {
      path.lineTo(x, top + 18 * sin(x / 45 + part * 9) + 9 * sin(x / 17 - part * 14));
    }
    return path
      ..lineTo(s.width, s.height)
      ..close();
  }

  @override
  bool shouldReclip(_Wave old) => old.part != part || old.lift != lift;
}
