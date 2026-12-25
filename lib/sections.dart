import 'package:flutter/material.dart';

import 'data.dart' as data;
import 'ui.dart';

/// Puts children in equal columns: `columns` on a wide screen, one on a phone.
class Grid extends StatelessWidget {
  const Grid({super.key, required this.columns, required this.children, this.minWidth = 900});
  final int columns;
  final double minWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final count = MediaQuery.sizeOf(context).width >= minWidth ? columns : 1;
      final width = (box.maxWidth - 20 * (count - 1)) / count;
      return Wrap(
        spacing: 20,
        runSpacing: 28,
        children: [for (final c in children) SizedBox(width: width, child: c)],
      );
    },
  );
}

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) => Wrapper(
    tone: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('About', 'Who I am', data.aboutPlace),
        Grid(
          columns: 2,
          children: [
            Reveal(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.aboutLead, style: body(22, weight: 500)),
                  const SizedBox(height: 16),
                  Text(data.aboutMore, style: body(16, color: soft)),
                ],
              ),
            ),
            Reveal(
              delay: 120,
              child: Frosted(
                child: Column(
                  children: [
                    for (final f in data.facts)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(f.$1, style: body(13, color: teal, weight: 700)),
                            ),
                            Expanded(child: Text(f.$2, style: body(14))),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

/// Used for both Experience and Education.
class Timeline extends StatelessWidget {
  const Timeline(this.title, this.kicker, this.sub, this.entries, {super.key});
  final String title, kicker, sub;
  final List<data.Entry> entries;

  @override
  Widget build(BuildContext context) => Wrapper(
    child: Column(
      children: [
        SectionTitle(title, kicker, sub),
        Grid(
          columns: 2,
          children: [
            for (var i = 0; i < entries.length; i++) Reveal(delay: i * 100, child: _EntryCard(entries[i])),
          ],
        ),
      ],
    ),
  );
}

class _EntryCard extends StatelessWidget {
  const _EntryCard(this.entry);
  final data.Entry entry;

  @override
  Widget build(BuildContext context) => Frosted(
    child: Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: entry.logo.isEmpty ? 24 : 72,
                child: Text(entry.label.toUpperCase(), style: body(12, color: teal, weight: 700)),
              ),
              const SizedBox(height: 8),
              Text(entry.title.toUpperCase(), style: display(34)),
              const SizedBox(height: 4),
              Text(entry.place, style: body(16, color: teal, weight: 500)),
              const SizedBox(height: 12),
              for (final p in entry.points) Bullet(p),
            ],
          ),
        ),
        if (entry.logo.isNotEmpty)
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(entry.logo, width: 72, height: 72, semanticLabel: '${entry.title} logo'),
          ),
      ],
    ),
  );
}

class Bullet extends StatelessWidget {
  const Bullet(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•  ', style: body(14, color: soft)),
        Expanded(
          child: Text(text, style: body(14, color: soft)),
        ),
      ],
    ),
  );
}

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) => Wrapper(
    child: Column(
      children: [
        const SectionTitle('Skills', 'Toolbox', 'What I work with'),
        Grid(
          columns: 3,
          children: [
            for (var i = 0; i < data.skills.length; i++)
              Reveal(delay: i * 100, child: _SkillBox(data.skills[i])),
          ],
        ),
      ],
    ),
  );
}

class _SkillBox extends StatelessWidget {
  const _SkillBox(this.skill);
  final data.Skill skill;

  @override
  Widget build(BuildContext context) => Hover(
    builder: (hovered) => AnimatedSlide(
      offset: Offset(0, hovered ? -.015 : 0),
      duration: const Duration(milliseconds: 250),
      child: Frosted(
        radius: 18,
        border: hovered ? const Color(0x550A7A8C) : Colors.white,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(skill.label.toUpperCase(), style: body(12, color: teal, weight: 700)),
              const SizedBox(height: 8),
              Text(skill.title.toUpperCase(), style: display(34)),
              const SizedBox(height: 10),
              Text(skill.text, style: body(14, color: soft)),
              const SizedBox(height: 18),
              Wrap(spacing: 8, runSpacing: 8, children: [for (final c in skill.chips) _Chip(c)]),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Chip extends StatelessWidget {
  const _Chip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    final logo = data.logos[label];
    return Hover(
      builder: (hovered) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: hovered ? teal : rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (logo != null) ...[
              AnimatedScale(
                scale: hovered ? 1.25 : 1,
                duration: const Duration(milliseconds: 200),
                child: Image.asset('assets/logos/$logo.png', width: 18, height: 18),
              ),
              const SizedBox(width: 8),
            ],
            Text(label, style: body(13)),
          ],
        ),
      ),
    );
  }
}

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) => Wrapper(
    child: Column(
      children: [
        const SectionTitle('Projects', 'Selected work', 'Built and shipped'),
        Grid(
          columns: 2,
          minWidth: 600,
          children: [
            for (var i = 0; i < data.projects.length; i++)
              Reveal(delay: (i % 2) * 120, child: _ProjectCard(data.projects[i])),
          ],
        ),
      ],
    ),
  );
}

class _ProjectImage extends StatelessWidget {
  const _ProjectImage(this.project);
  final data.Project project;

  @override
  Widget build(BuildContext context) => project.image.isNotEmpty
      ? Image.asset(project.image, fit: BoxFit.cover, semanticLabel: project.title)
      : Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF2B2D6B), Color(0xFF6F7FF0)]),
          ),
          child: Text(
            project.title.toUpperCase(),
            textAlign: TextAlign.center,
            style: body(20, color: Colors.white, weight: 800),
          ),
        );
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.project);
  final data.Project project;

  void _details(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: paper,
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AspectRatio(aspectRatio: 1.9, child: _ProjectImage(project)),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(project.tag.toUpperCase(), style: body(12, color: teal, weight: 700)),
                      Text(project.title.toUpperCase(), style: display(36)),
                      const SizedBox(height: 12),
                      for (final p in project.points) Bullet(p),
                      const SizedBox(height: 16),
                      CutButton('Close', onTap: () => Navigator.pop(context)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Hover(
        builder: (hovered) => AnimatedSlide(
          offset: Offset(0, hovered ? -.03 : 0),
          duration: const Duration(milliseconds: 300),
          child: GestureDetector(
            onTap: () => _details(context),
            child: ClipPath(
              clipper: const CutCorners(),
              child: AspectRatio(
                aspectRatio: 1.9,
                child: AnimatedScale(
                  scale: hovered ? 1.06 : 1,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  child: _ProjectImage(project),
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 14),
      Text(project.tag.toUpperCase(), style: body(11, color: teal, weight: 700)),
      Text(project.title.toUpperCase(), style: display(32)),
      const SizedBox(height: 6),
      Text(project.text, style: body(14, color: soft)),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          CutButton('Details', arrow: true, onTap: () => _details(context)),
          if (project.url.isNotEmpty)
            CutButton('Live site', arrow: true, line: true, onTap: () => openLink(project.url)),
        ],
      ),
    ],
  );
}

class Contact extends StatelessWidget {
  const Contact({super.key, required this.onTop});
  final VoidCallback onTop;

  @override
  Widget build(BuildContext context) => Wrapper(
    tone: true,
    child: Column(
      children: [
        Grid(
          columns: 2,
          children: [
            Reveal(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("LET'S\nWORK.", style: display(84)),
                  const SizedBox(height: 10),
                  Text(data.contactSub, style: body(16, color: soft)),
                ],
              ),
            ),
            Reveal(
              delay: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final c in data.contacts)
                    Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        onTap: () => openLink(c.$3),
                        title: Text(c.$1.toUpperCase(), style: body(11, color: teal, weight: 700)),
                        subtitle: Text(c.$2, style: body(17, weight: 500)),
                        trailing: const Icon(Icons.north_east, size: 18),
                        shape: const Border(bottom: BorderSide(color: rule)),
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(data.reference, style: body(13, color: soft)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 48),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 24,
            runSpacing: 8,
            children: [
              Text(data.name.toUpperCase(), style: display(24)),
              Text(data.footer, style: body(13, color: soft)),
              TextButton(
                onPressed: onTop,
                child: Text('Back to top ↑', style: body(13, color: teal, weight: 600)),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
