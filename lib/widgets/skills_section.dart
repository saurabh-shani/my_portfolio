import 'dart:ui';

import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const List<_SkillCategory> categories = [
    _SkillCategory(
      title: 'Mobile Development',
      subtitle: 'Cross-platform application development',
      icon: Icons.phone_android_rounded,
      skills: ['Flutter', 'Dart'],
      number: '01',
      featured: true,
    ),
    _SkillCategory(
      title: 'API & Backend Integration',
      subtitle: 'Connecting applications with services',
      icon: Icons.cloud_outlined,
      skills: ['REST APIs', 'Dio', 'Firebase'],
      number: '02',
      featured: true,
    ),
    _SkillCategory(
      title: 'Database & Local Storage',
      subtitle: 'Managing structured and local data',
      icon: Icons.storage_rounded,
      skills: ['Hive', 'SQLite'],
      number: '03',
    ),
    _SkillCategory(
      title: 'Authentication & Security',
      subtitle: 'Building secure user experiences',
      icon: Icons.security_rounded,
      skills: ['Multi-Factor Authentication', 'Biometric Authentication'],
      number: '04',
    ),
    _SkillCategory(
      title: 'Maps & Location',
      subtitle: 'Location-based application features',
      icon: Icons.location_on_outlined,
      skills: ['Google Maps Platform'],
      number: '05',
    ),
    _SkillCategory(
      title: 'Data Recognition',
      subtitle: 'Extracting information from documents',
      icon: Icons.document_scanner_outlined,
      skills: ['OCR'],
      number: '06',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeading(context),
              const SizedBox(height: 45),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  if (width < 700) {
                    return Column(
                      children: categories.map((category) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _SkillCard(category: category),
                        );
                      }).toList(),
                    );
                  }

                  final isTablet = width < 950;
                  final spacing = 18.0;
                  final cardWidth = (width - spacing) / 2;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: categories.map((category) {
                      return SizedBox(
                        width: cardWidth,
                        child: _SkillCard(
                          category: category,
                          compact: isTablet,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 35),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(height: 2, width: 28, color: colors.primary),
            const SizedBox(width: 10),
            Text(
              'WHAT I WORK WITH',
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
          'My technical\nexpertise.',
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: -1.8,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'A collection of technologies and tools I use to '
            'build reliable, secure and meaningful applications.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.8,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.auto_awesome_rounded, size: 18, color: colors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Always learning. Always building. Always improving.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _SkillCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> skills;
  final String number;
  final bool featured;

  const _SkillCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.skills,
    required this.number,
    this.featured = false,
  });
}

class _SkillCard extends StatefulWidget {
  final _SkillCategory category;
  final bool compact;

  const _SkillCard({required this.category, this.compact = false});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final category = widget.category;

    final accent = colors.primary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _isHovered ? -7 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: accent.withValues(alpha: 0.15),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              constraints: BoxConstraints(
                minHeight: widget.compact ? 230 : 245,
              ),
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: _isHovered
                      ? accent.withValues(alpha: 0.55)
                      : colors.outline.withValues(alpha: 0.22),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -12,
                    top: -20,
                    child: Text(
                      category.number,
                      style: TextStyle(
                        fontSize: 82,
                        fontWeight: FontWeight.w900,
                        color: accent.withValues(alpha: 0.045),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 54,
                            width: 54,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  accent,
                                  accent.withValues(alpha: 0.65),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: Icon(
                              category.icon,
                              color: Colors.white,
                              size: 27,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.arrow_outward_rounded,
                            color: _isHovered
                                ? accent
                                : colors.onSurfaceVariant.withValues(
                                    alpha: 0.5,
                                  ),
                            size: 21,
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        category.title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        category.subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 8,
                        runSpacing: 9,
                        children: category.skills.map((skill) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.09),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.16),
                              ),
                            ),
                            child: Text(
                              skill,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.onSurface,
                                fontWeight: FontWeight.w700,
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
          ),
        ),
      ),
    );
  }
}
