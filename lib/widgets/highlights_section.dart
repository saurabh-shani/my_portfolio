import 'package:flutter/material.dart';

class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  static const List<_Highlight> highlights = [
    _Highlight(
      title: 'Complex Form Handling',
      description:
          'Building dynamic forms with multiple fields, '
          'validation rules, conditional inputs and '
          'multi-step user workflows.',
      icon: Icons.dynamic_form_rounded,
      tags: ['Dynamic Forms', 'Validation', 'Workflows'],
    ),
    _Highlight(
      title: 'Secure Authentication',
      description:
          'Implementing authentication workflows with '
          'multi-factor authentication and biometric verification.',
      icon: Icons.verified_user_outlined,
      tags: ['MFA', 'Biometrics', 'Security'],
    ),
    _Highlight(
      title: 'REST API Integration',
      description:
          'Connecting applications with backend services, '
          'handling API responses, exceptions and network errors.',
      icon: Icons.api_rounded,
      tags: ['REST APIs', 'Dio', 'JSON'],
    ),
    _Highlight(
      title: 'Local Data Management',
      description:
          'Managing application data locally using structured '
          'storage solutions for reliable data persistence.',
      icon: Icons.storage_rounded,
      tags: ['Hive', 'SQLite', 'Persistence'],
    ),
    _Highlight(
      title: 'OCR Integration',
      description:
          'Working with optical character recognition '
          'capabilities for document and text recognition workflows.',
      icon: Icons.document_scanner_outlined,
      tags: ['OCR', 'Text Recognition'],
    ),
    _Highlight(
      title: 'Maps & Location Services',
      description:
          'Integrating map and location capabilities into '
          'applications using Google Maps Platform.',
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BEYOND THE BASICS',
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Technical Highlights',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Some of the engineering capabilities and '
                'implementation areas I have worked with.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  final columns = width >= 950
                      ? 3
                      : width >= 600
                      ? 2
                      : 1;

                  const spacing = 20.0;
                  final cardWidth = (width - spacing * (columns - 1)) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: highlights.map((highlight) {
                      return SizedBox(
                        width: cardWidth,
                        child: _HighlightCard(highlight: highlight),
                      );
                    }).toList(),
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

  const _HighlightCard({required this.highlight});

  @override
  State<_HighlightCard> createState() => _HighlightCardState();
}

class _HighlightCardState extends State<_HighlightCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? colorScheme.primary
                : colorScheme.outlineVariant,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(widget.highlight.icon, size: 34, color: colorScheme.primary),
            const SizedBox(height: 20),
            Text(
              widget.highlight.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.highlight.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.highlight.tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tag,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
