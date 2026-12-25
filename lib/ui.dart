import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const paper = Color(0xFFEEF3F4);
const ink = Color(0xFF0B1026);
const soft = Color(0xFF4B5575);
const teal = Color(0xFF0A7A8C);
const yellow = Color(0xFFFFD43B);
const rule = Color(0x220B1026);

/// Big condensed headline font.
TextStyle display(double size, {Color color = ink}) => TextStyle(
  fontFamily: 'Display',
  fontSize: size,
  height: 1.02,
  color: color,
  fontWeight: FontWeight.w800,
  fontVariations: const [FontVariation('wght', 800), FontVariation('wdth', 75), FontVariation('opsz', 96)],
);

/// Normal text font.
TextStyle body(double size, {Color color = ink, double weight = 400}) => TextStyle(
  fontFamily: 'Body',
  fontSize: size,
  height: 1.55,
  color: color,
  fontVariations: [FontVariation('wght', weight)],
);

Future<void> openLink(String url) async {
  await launchUrl(Uri.parse(url));
}

bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= 900;

/// Centres a section and keeps side margins.
class Wrapper extends StatelessWidget {
  const Wrapper({super.key, required this.child, this.tone = false});
  final Widget child;
  final bool tone;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      color: tone ? const Color(0x99E2ECEE) : null,
      padding: EdgeInsets.symmetric(horizontal: (w * .05).clamp(16, 72), vertical: 56),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1280),
        child: SizedBox(width: double.infinity, child: child),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, this.kicker, this.sub, {super.key});
  final String title, kicker, sub;

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.sizeOf(context).width * .085).clamp(52.0, 104.0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 34),
      child: Reveal(
        child: _FullWidth(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            runSpacing: 8,
            children: [
              Wipe(child: Text(title.toUpperCase(), style: display(size))),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(kicker.toUpperCase(), style: body(12, color: teal, weight: 700)),
                  Text(sub.toUpperCase(), style: body(12, color: soft)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullWidth extends StatelessWidget {
  const _FullWidth({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, child: child);
}

/// Fades and slides its child in when it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = 0});
  final Widget child;
  final int delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  ScrollPosition? _position;
  bool _shown = false;
  bool _queued = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_shown || _queued || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy > MediaQuery.sizeOf(context).height * .92) return;
    _queued = true;
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) setState(() => _shown = true);
    });
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedSlide(
    offset: _shown ? Offset.zero : const Offset(0, .06),
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOutCubic,
    child: AnimatedOpacity(
      opacity: _shown ? 1 : 0,
      duration: const Duration(milliseconds: 700),
      child: _Shown(shown: _shown, child: widget.child),
    ),
  );
}

/// Rebuilds with `hovered` so a child can react to the mouse.
class Hover extends StatefulWidget {
  const Hover({super.key, required this.builder});
  final Widget Function(bool hovered) builder;

  @override
  State<Hover> createState() => _HoverState();
}

class _HoverState extends State<Hover> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hovered = true),
    onExit: (_) => setState(() => _hovered = false),
    child: widget.builder(_hovered),
  );
}

/// See-through white box that blurs what is behind it.
class Frosted extends StatelessWidget {
  const Frosted({
    super.key,
    required this.child,
    this.radius = 16,
    this.padding = const EdgeInsets.all(24),
    this.border = Colors.white,
    this.blur = false,
  });
  final Widget child;
  final double radius;
  final EdgeInsets padding;
  final Color border;
  final bool blur;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Color(blur ? 0x8CFFFFFF : 0xD9FFFFFF),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border),
      ),
      child: child,
    );
    if (!blur) return box;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), child: box),
    );
  }
}

/// Cuts two opposite corners, like the buttons and pictures on the website.
class CutCorners extends CustomClipper<Path> {
  const CutCorners([this.cut = 14]);
  final double cut;

  @override
  Path getClip(Size s) => Path()
    ..moveTo(cut, 0)
    ..lineTo(s.width, 0)
    ..lineTo(s.width, s.height - cut)
    ..lineTo(s.width - cut, s.height)
    ..lineTo(0, s.height)
    ..lineTo(0, cut)
    ..close();

  @override
  bool shouldReclip(CutCorners old) => old.cut != cut;
}

class CutButton extends StatelessWidget {
  const CutButton(this.label, {super.key, required this.onTap, this.arrow = false, this.line = false});
  final bool arrow, line;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Hover(
    builder: (hovered) => GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: ClipPath(
          clipper: const CutCorners(9),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            color: line ? (hovered ? teal : const Color(0x1A0A7A8C)) : (hovered ? ink : teal),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label.toUpperCase(),
                  style: body(12, color: line && !hovered ? teal : Colors.white, weight: 700),
                ),
                if (arrow) ...[
                  const SizedBox(width: 8),
                  Icon(Icons.north_east, size: 14, color: line && !hovered ? teal : Colors.white),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// Faint map-like lines behind the page.
class Contours extends CustomPainter {
  const Contours();

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(7);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0x240B1026);
    for (var y = 160.0; y < size.height + 300; y += 520) {
      for (final x in [size.width * .14, size.width * .84]) {
        final centre = Offset(x, y + random.nextDouble() * 220);
        final phase = random.nextDouble() * 6;
        for (var r = 40.0; r < 520; r += 44) {
          final path = Path();
          for (var i = 0; i <= 72; i++) {
            final a = i / 72 * pi * 2;
            final wobble = 1 + .18 * sin(a * 3 + phase + r / 140) + .08 * sin(a * 5 - phase);
            final p = centre + Offset(cos(a) * r * wobble * 1.25, sin(a) * r * wobble);
            i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
          }
          canvas.drawPath(path, line);
        }
      }
    }
  }

  @override
  bool shouldRepaint(Contours old) => false;
}

/// A teal bar sweeps across a heading and leaves the words behind it.
class Wipe extends StatelessWidget {
  const Wipe({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: _Shown.of(context) ? 1 : 0),
    duration: const Duration(milliseconds: 1100),
    curve: Curves.easeInOutCubic,
    builder: (context, t, words) => ClipRect(
      child: Stack(
        children: [
          Opacity(opacity: t < .5 ? 0 : 1, child: words),
          Positioned.fill(
            child: FractionallySizedBox(
              alignment: t < .5 ? Alignment.centerLeft : Alignment.centerRight,
              widthFactor: (t < .5 ? t * 2 : (1 - t) * 2).clamp(0.0, 1.0),
              child: const ColoredBox(color: teal),
            ),
          ),
        ],
      ),
    ),
    child: child,
  );
}

/// The small corner brackets of the cards on the website.
class Brackets extends StatelessWidget {
  const Brackets({super.key, required this.child, this.padding = const EdgeInsets.all(18)});
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Hover(
    builder: (hovered) => CustomPaint(
      foregroundPainter: _BracketPainter(hovered ? 26 : 16, hovered ? teal : const Color(0x800B1026)),
      child: Container(color: const Color(0x8CFFFFFF), padding: padding, child: child),
    ),
  );
}

class _BracketPainter extends CustomPainter {
  const _BracketPainter(this.length, this.color);
  final double length;
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (final c in [Offset.zero, Offset(s.width, 0), Offset(0, s.height), Offset(s.width, s.height)]) {
      final dx = c.dx == 0 ? length : -length;
      final dy = c.dy == 0 ? length : -length;
      canvas.drawPath(
        Path()
          ..moveTo(c.dx + dx, c.dy)
          ..lineTo(c.dx, c.dy)
          ..lineTo(c.dx, c.dy + dy),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_BracketPainter old) => old.length != length || old.color != color;
}

/// Tells the widgets inside a Reveal whether it is on screen yet.
class _Shown extends InheritedWidget {
  const _Shown({required this.shown, required super.child});
  final bool shown;

  static bool of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<_Shown>()?.shown ?? true;

  @override
  bool updateShouldNotify(_Shown old) => old.shown != shown;
}
