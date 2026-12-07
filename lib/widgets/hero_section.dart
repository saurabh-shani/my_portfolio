import 'package:flutter/material.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _imageFadeAnimation;
  late final Animation<Offset> _imageSlideAnimation;

  bool _isHovering = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
          ),
        );

    _imageFadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 1.0, curve: Curves.easeOut),
    );

    _imageSlideAnimation =
        Tween<Offset>(begin: const Offset(0.15, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.25, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final isMobile = width < 650;
              final isTablet = width >= 650 && width < 900;
              final isStacked = isMobile || isTablet;

              final imageSize = isMobile ? 240.0 : 280.0;

              return Flex(
                direction: isStacked ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: isStacked ? 0 : 3,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "HELLO, I'M",
                              style: TextStyle(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Saurabh Shani',
                              style: theme.textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Flutter Developer',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Project Consultant at EY  •  '
                              '4+ Years of Experience',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Building scalable, responsive and '
                              'user-friendly applications with '
                              'Flutter and Dart. Passionate about '
                              'creating seamless digital experiences '
                              'and solving real-world problems.',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                height: 1.7,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Wrap(
                              spacing: 16,
                              runSpacing: 12,
                              children: [
                                FilledButton(
                                  onPressed: () {
                                    // Contact section navigation
                                  },
                                  child: const Text('Get in Touch'),
                                ),
                                OutlinedButton(
                                  onPressed: () {
                                    // Resume download action
                                  },
                                  child: const Text('Download Resume'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  if (!isStacked) const SizedBox(width: 60),
                  if (isStacked) const SizedBox(height: 40),

                  Expanded(
                    flex: isStacked ? 0 : 2,
                    child: FadeTransition(
                      opacity: _imageFadeAnimation,
                      child: SlideTransition(
                        position: _imageSlideAnimation,
                        child: MouseRegion(
                          onEnter: (_) {
                            if (!isStacked) {
                              setState(() => _isHovering = true);
                            }
                          },
                          onExit: (_) {
                            setState(() => _isHovering = false);
                          },
                          child: AnimatedScale(
                            scale: _isHovering && !isStacked ? 1.03 : 1.0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                            child: Container(
                              height: isStacked ? imageSize : 350,
                              width: isStacked ? imageSize : double.infinity,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(32),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary.withValues(
                                      alpha: _isHovering && !isStacked
                                          ? 0.20
                                          : 0.08,
                                    ),
                                    blurRadius: _isHovering && !isStacked
                                        ? 30
                                        : 15,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.person_outline_rounded,
                                size: 150,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
