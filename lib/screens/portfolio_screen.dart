import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:my_portfolio_web/widgets/about_section.dart';
import 'package:my_portfolio_web/widgets/contact_section.dart';
import 'package:my_portfolio_web/widgets/experience_section.dart';
import 'package:my_portfolio_web/widgets/hero_section.dart';
import 'package:my_portfolio_web/widgets/highlights_section.dart';
import 'package:my_portfolio_web/widgets/scroll_reveal.dart';
import 'package:my_portfolio_web/widgets/skills_section.dart';

class PortfolioScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final String accentName;
  final Map<String, Color> accentColors;

  final ValueChanged<ThemeMode> onThemeChanged;
  final ValueChanged<String> onAccentChanged;

  const PortfolioScreen({
    super.key,
    required this.themeMode,
    required this.accentName,
    required this.accentColors,
    required this.onThemeChanged,
    required this.onAccentChanged,
  });

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _highlightsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  bool _showBackToTop = false;
  String _activeSection = 'Home';

  late final Map<String, GlobalKey> _sectionKeys = {
    'Home': _homeKey,
    'About': _aboutKey,
    'Skills': _skillsKey,
    'Experience': _experienceKey,
    'Highlights': _highlightsKey,
    'Contact': _contactKey,
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // SCROLL HANDLING
  // --------------------------------------------------

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    final shouldShow = _scrollController.offset > 400;

    if (shouldShow != _showBackToTop) {
      setState(() {
        _showBackToTop = shouldShow;
      });
    }

    _updateActiveSection();
  }

  void _updateActiveSection() {
    if (!_scrollController.hasClients) return;

    const activationLine = 150.0;
    String currentSection = 'Home';

    for (final entry in _sectionKeys.entries) {
      final sectionContext = entry.value.currentContext;
      if (sectionContext == null) continue;

      final renderObject = sectionContext.findRenderObject();

      if (renderObject is! RenderBox || !renderObject.hasSize) {
        continue;
      }

      final sectionTop = renderObject.localToGlobal(Offset.zero).dy;

      if (sectionTop <= activationLine) {
        currentSection = entry.key;
      }
    }

    // Make Contact active when the user reaches the bottom.
    if (_scrollController.position.atEdge &&
        _scrollController.position.pixels > 0) {
      currentSection = 'Contact';
    }

    if (currentSection != _activeSection && mounted) {
      setState(() {
        _activeSection = currentSection;
      });
    }
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final targetContext = key.currentContext;

    if (targetContext == null) return;

    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
      alignment: 0,
    );
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;

    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _navigateTo(String section) {
    final key = _sectionKeys[section];

    if (key != null) {
      _scrollTo(key);
    }
  }

  // --------------------------------------------------
  // DESKTOP NAVIGATION
  // --------------------------------------------------

  Widget _buildDesktopNavigation() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _sectionKeys.keys.map((section) {
        final isActive = section == _activeSection;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: TextButton(
            onPressed: () => _navigateTo(section),
            style: TextButton.styleFrom(
              foregroundColor: isActive
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
              textStyle: TextStyle(
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            child: Text(section),
          ),
        );
      }).toList(),
    );
  }

  // --------------------------------------------------
  // MOBILE NAVIGATION
  // --------------------------------------------------

  Widget _buildMobileNavigation() {
    final theme = Theme.of(context);

    return PopupMenuButton<String>(
      tooltip: 'Navigate to section',
      icon: const Icon(Icons.menu_rounded),
      onSelected: _navigateTo,
      itemBuilder: (context) => _sectionKeys.keys.map((section) {
        return PopupMenuItem<String>(
          value: section,
          child: Text(
            section,
            style: TextStyle(
              fontWeight: section == _activeSection
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: section == _activeSection
                  ? theme.colorScheme.primary
                  : null,
            ),
          ),
        );
      }).toList(),
    );
  }

  // --------------------------------------------------
  // THEME SELECTOR
  // --------------------------------------------------

  Widget _buildThemeSelector() {
    return PopupMenuButton<ThemeMode>(
      tooltip: 'Change theme',
      icon: const Icon(Icons.brightness_6_outlined),
      initialValue: widget.themeMode,
      onSelected: widget.onThemeChanged,
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: ThemeMode.system,
          child: Row(
            children: [
              Icon(Icons.settings_suggest_outlined, size: 19),
              SizedBox(width: 12),
              Text('System theme'),
            ],
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.light,
          child: Row(
            children: [
              Icon(Icons.light_mode_outlined, size: 19),
              SizedBox(width: 12),
              Text('Light mode'),
            ],
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.dark,
          child: Row(
            children: [
              Icon(Icons.dark_mode_outlined, size: 19),
              SizedBox(width: 12),
              Text('Dark mode'),
            ],
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // ACCENT COLOR SELECTOR
  // --------------------------------------------------

  Widget _buildAccentSelector() {
    final colorScheme = Theme.of(context).colorScheme;

    return PopupMenuButton<String>(
      tooltip: 'Choose accent color',
      icon: Icon(
        Icons.palette_outlined,
        color: widget.accentColors[widget.accentName] ?? colorScheme.primary,
      ),
      initialValue: widget.accentName,
      onSelected: widget.onAccentChanged,
      itemBuilder: (context) => widget.accentColors.entries.map((entry) {
        return PopupMenuItem<String>(
          value: entry.key,
          child: Row(
            children: [
              CircleAvatar(radius: 10, backgroundColor: entry.value),
              const SizedBox(width: 12),
              Text(entry.key),
              if (entry.key == widget.accentName) ...[
                const Spacer(),
                const Icon(Icons.check_rounded, size: 18),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  // --------------------------------------------------
  // GLASS APP BAR
  // --------------------------------------------------

  PreferredSizeWidget _buildGlassAppBar() {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    final isDesktop = screenWidth >= 1100;
    final isCompact = screenWidth < 420;

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 76,
      backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.72),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.15),
                ),
              ),
            ),
          ),
        ),
      ),
      title: InkWell(
        onTap: _scrollToTop,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'S',
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
              ),
              if (!isCompact) ...[
                const SizedBox(width: 10),
                const Text(
                  'Saurabh Shani',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (isDesktop) _buildDesktopNavigation() else _buildMobileNavigation(),
        _buildThemeSelector(),
        _buildAccentSelector(),
        const SizedBox(width: 8),
      ],
    );
  }

  // --------------------------------------------------
  // MAIN PORTFOLIO
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildGlassAppBar(),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            KeyedSubtree(
              key: _homeKey,
              child: HeroSection(onContactTap: () => _scrollTo(_contactKey)),
            ),
            KeyedSubtree(
              key: _aboutKey,
              child: ScrollReveal(
                scrollController: _scrollController,
                child: const AboutSection(),
              ),
            ),
            KeyedSubtree(
              key: _skillsKey,
              child: ScrollReveal(
                scrollController: _scrollController,
                child: const SkillsSection(),
              ),
            ),
            KeyedSubtree(
              key: _experienceKey,
              child: ScrollReveal(
                scrollController: _scrollController,
                child: const ExperienceSection(),
              ),
            ),
            KeyedSubtree(
              key: _highlightsKey,
              child: ScrollReveal(
                scrollController: _scrollController,
                child: const HighlightsSection(),
              ),
            ),
            KeyedSubtree(
              key: _contactKey,
              child: ScrollReveal(
                scrollController: _scrollController,
                child: const ContactSection(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: IgnorePointer(
        ignoring: !_showBackToTop,
        child: AnimatedScale(
          scale: _showBackToTop ? 1 : 0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: FloatingActionButton.small(
            onPressed: _scrollToTop,
            tooltip: 'Back to top',
            child: const Icon(Icons.arrow_upward_rounded),
          ),
        ),
      ),
    );
  }
}
