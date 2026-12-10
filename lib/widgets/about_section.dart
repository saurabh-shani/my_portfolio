import 'dart:ui';

import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 100),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow.withValues(alpha: 0.55),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionHeading(context),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 700;
                  final isTablet = constraints.maxWidth < 950;

                  if (isMobile) {
                    return Column(
                      children: [
                        _buildIntroductionCard(context),
                        const SizedBox(height: 16),
                        _buildExperienceCard(context),
                        const SizedBox(height: 16),
                        _buildPhilosophyCard(context),
                        const SizedBox(height: 16),
                        _buildTechnologyCard(context),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: isTablet ? 3 : 5,
                              child: _buildIntroductionCard(context),
                            ),
                            const SizedBox(width: 18),
                            Expanded(
                              flex: isTablet ? 2 : 3,
                              child: _buildExperienceCard(context),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 3,
                              child: _buildPhilosophyCard(context),
                            ),
                            const SizedBox(width: 18),
                            Expanded(
                              flex: 2,
                              child: _buildTechnologyCard(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 28, height: 2, color: colors.primary),
            const SizedBox(width: 10),
            Text(
              'GET TO KNOW ME',
              style: TextStyle(
                color: colors.primary,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.5,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'A little about\nwho I am.',
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: -1.8,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'The person behind the code, ideas and experiences.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildGlassCard({
    required BuildContext context,
    required Widget child,
    required Color accent,
    double minHeight = 220,
    EdgeInsets padding = const EdgeInsets.all(28),
  }) {
    return _AboutGlassCard(
      accent: accent,
      minHeight: minHeight,
      padding: padding,
      child: child,
    );
  }

  Widget _buildIntroductionCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildGlassCard(
      context: context,
      accent: colors.primary,
      minHeight: 340,
      child: Stack(
        children: [
          Positioned(
            right: -35,
            bottom: -60,
            child: Icon(
              Icons.blur_on_rounded,
              size: 210,
              color: colors.primary.withValues(alpha: 0.07),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _label('01 / INTRODUCTION', colors.primary),
              const SizedBox(height: 28),
              Text(
                'Turning ideas into\n',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              Text(
                'digital experiences.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "I'm a Flutter Developer and Project Consultant at EY "
                "with over 4 years of professional experience in "
                "application development.\n\n"
                "My work involves building cross-platform applications, "
                "integrating REST APIs, implementing secure authentication, "
                "and developing complex user workflows.",
                style: theme.textTheme.bodyLarge?.copyWith(
                  height: 1.8,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildGlassCard(
      context: context,
      accent: colors.secondary,
      minHeight: 340,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('02 / PROFESSIONAL JOURNEY', colors.primary),
          const SizedBox(height: 25),
          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(19),
            ),
            child: Icon(
              Icons.business_center_rounded,
              color: colors.primary,
              size: 30,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Ernst & Young',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Project Consultant',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 25),
          Divider(color: colors.outlineVariant),
          const SizedBox(height: 18),
          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                size: 19,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(width: 10),
              Text(
                'Since July 2022',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Icon(Icons.trending_up_rounded, size: 19, color: colors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '4+ years of experience',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhilosophyCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildGlassCard(
      context: context,
      accent: colors.tertiary,
      minHeight: 235,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('03 / MY APPROACH', colors.primary),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                color: colors.primary,
                size: 34,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Thoughtful development. Meaningful experiences.',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'I enjoy solving technical challenges, writing '
            'maintainable code, and continuously improving my '
            'development skills. I believe great applications '
            'combine reliable engineering with thoughtful design.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechnologyCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const technologies = [
      'Flutter',
      'Dart',
      'REST APIs',
      'Firebase',
      'Hive',
      'SQLite',
      'Dio',
      'OCR',
    ];

    return _buildGlassCard(
      context: context,
      accent: colors.primary,
      minHeight: 235,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('04 / TECH STACK', colors.primary),
          const SizedBox(height: 22),
          Text(
            'Tools I work with',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 9,
            runSpacing: 10,
            children: technologies.map((technology) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: colors.primary.withValues(alpha: 0.18),
                  ),
                ),
                child: Text(
                  technology,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _label(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.6,
        fontSize: 10,
      ),
    );
  }
}

class _AboutGlassCard extends StatefulWidget {
  final Widget child;
  final Color accent;
  final double minHeight;
  final EdgeInsets padding;

  const _AboutGlassCard({
    required this.child,
    required this.accent,
    required this.minHeight,
    required this.padding,
  });

  @override
  State<_AboutGlassCard> createState() => _AboutGlassCardState();
}

class _AboutGlassCardState extends State<_AboutGlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -7 : 0, 0),
        constraints: BoxConstraints(minHeight: widget.minHeight),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            if (_hovered)
              BoxShadow(
                color: widget.accent.withValues(alpha: 0.13),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              width: double.infinity,
              padding: widget.padding,
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: _hovered
                      ? widget.accent.withValues(alpha: 0.55)
                      : colors.outline.withValues(alpha: 0.2),
                ),
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
