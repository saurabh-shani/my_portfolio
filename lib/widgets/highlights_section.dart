import 'package:flutter/material.dart';

class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  static const List<_Highlight> highlights = [
    _Highlight(
      title: 'Complex Form Handling',
      description:
          'Building dynamic forms with multiple fields, validation rules, '
          'conditional inputs and multi-step user workflows.',
      icon: Icons.dynamic_form_rounded,
      tags: ['Dynamic Forms', 'Validation', 'Workflows'],
    ),
    _Highlight(
      title: 'Secure Authentication',
      description:
          'Implementing authentication workflows with multi-factor '
          'authentication and biometric verification.',
      icon: Icons.verified_user_outlined,
      tags: ['MFA', 'Biometrics', 'Security'],
    ),
    _Highlight(
      title: 'REST API Integration',
      description:
          'Connecting applications with backend services, handling API '
          'responses, exceptions and network errors.',
      icon: Icons.api_rounded,
      tags: ['REST APIs', 'Dio', 'JSON'],
    ),
    _Highlight(
      title: 'Local Data Management',
      description:
          'Managing application data locally using structured storage '
          'solutions for reliable data persistence.',
      icon: Icons.storage_rounded,
      tags: ['Hive', 'SQLite', 'Persistence'],
    ),
    _Highlight(
      title: 'OCR Integration',
      description:
          'Working with optical character recognition capabilities for '
          'document and text recognition workflows.',
      icon: Icons.document_scanner_outlined,
      tags: ['OCR', 'Text Recognition'],
    ),
    _Highlight(
      title: 'Maps & Location Services',
      description:
          'Integrating map and location capabilities into applications '
          'using Google Maps Platform.',
      icon: Icons.map_outlined,
      tags: ['Google Maps', 'Location'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 90),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.20),
                  ),
                ),
                child: Text(
                  'WHAT I BRING TO THE TABLE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.8,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Technical Highlights',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  'A closer look at the engineering capabilities and '
                  'implementation areas I bring to application development.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.7,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  final columns = width >= 950
                      ? 3
                      : width >= 600
                      ? 2
                      : 1;

                  const spacing = 18.0;

                  final cardWidth = (width - spacing * (columns - 1)) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: List.generate(highlights.length, (index) {
                      return SizedBox(
                        width: cardWidth,
                        child: _HighlightCard(
                          highlight: highlights[index],
                          index: index,
                        ),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Highlight {
  final String title;
  final String description;
  final IconData icon;
  final List<String> tags;

  const _Highlight({
    required this.title,
    required this.description,
    required this.icon,
    required this.tags,
  });
}

class _HighlightCard extends StatefulWidget {
  final _Highlight highlight;
  final int index;

  const _HighlightCard({required this.highlight, required this.index});

  @override
  State<_HighlightCard> createState() => _HighlightCardState();
}

class _HighlightCardState extends State<_HighlightCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = colorScheme.primary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        constraints: const BoxConstraints(minHeight: 320),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [colorScheme.surfaceContainerLow, colorScheme.surface],
          ),
          border: Border.all(
            color: _isHovered
                ? accent.withValues(alpha: 0.65)
                : colorScheme.outlineVariant.withValues(alpha: 0.65),
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: accent.withValues(alpha: 0.14),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -8,
              top: -20,
              child: Text(
                (widget.index + 1).toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: 76,
                  fontWeight: FontWeight.w900,
                  color: accent.withValues(alpha: 0.055),
                  height: 1,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [accent, accent.withValues(alpha: 0.65)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.22),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    widget.highlight.icon,
                    size: 26,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  widget.highlight.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.highlight.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.highlight.tags.map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.13),
                        ),
                      ),
                      child: Text(
                        tag,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
