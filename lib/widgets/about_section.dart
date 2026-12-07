import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GET TO KNOW ME',
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'About Me',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 700;

                  final aboutContent = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Turning ideas into digital experiences.',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "I'm a Flutter Developer and Project "
                        "Consultant at EY with over 4 years of "
                        "professional experience in application "
                        "development.\n\n"
                        "My work involves building cross-platform "
                        "applications, integrating REST APIs, "
                        "implementing secure authentication, and "
                        "developing complex user workflows.\n\n"
                        "I enjoy solving technical challenges, "
                        "writing maintainable code, and continuously "
                        "improving my development skills.",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.8,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  );

                  final experienceCard = _AboutInfoCard(
                    children: const [
                      _AboutInfo(
                        icon: Icons.work_outline,
                        title: 'Current Organization',
                        value: 'Ernst & Young (EY)',
                      ),
                      _AboutInfo(
                        icon: Icons.badge_outlined,
                        title: 'Current Role',
                        value: 'Project Consultant',
                      ),
                      _AboutInfo(
                        icon: Icons.calendar_month_outlined,
                        title: 'Professional Journey',
                        value: 'Since July 2022',
                      ),
                      _AboutInfo(
                        icon: Icons.code_rounded,
                        title: 'Primary Technology',
                        value: 'Flutter & Dart',
                      ),
                    ],
                  );

                  if (isMobile) {
                    return Column(
                      children: [
                        aboutContent,
                        const SizedBox(height: 32),
                        experienceCard,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: aboutContent),
                      const SizedBox(width: 48),
                      Expanded(flex: 2, child: experienceCard),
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
}

class _AboutInfoCard extends StatefulWidget {
  final List<Widget> children;

  const _AboutInfoCard({required this.children});

  @override
  State<_AboutInfoCard> createState() => _AboutInfoCardState();
}

class _AboutInfoCardState extends State<_AboutInfoCard> {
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
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? colorScheme.primary
                : colorScheme.outlineVariant,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: colorScheme.primary.withOpacity(0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < widget.children.length; i++) ...[
              widget.children[i],
              if (i != widget.children.length - 1) const Divider(height: 32),
            ],
          ],
        ),
      ),
    );
  }
}

class _AboutInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _AboutInfo({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: colorScheme.onPrimaryContainer, size: 22),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodySmall),
              const SizedBox(height: 4),
              Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
