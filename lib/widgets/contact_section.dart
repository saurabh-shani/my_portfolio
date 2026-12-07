import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  static const String email = 'shanisaurabh37@gmail.com';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/saurabh-shani-a0b11517b/';

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      color: colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Column(
            children: [
              Text(
                "LET'S CONNECT",
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Get in Touch',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "I'm always open to connecting with fellow "
                "developers, discussing technology, and "
                "exploring interesting opportunities.",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 36),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 16,
                children: [
                  _ContactHoverButton(
                    child: FilledButton.icon(
                      onPressed: () => _launchUrl('mailto:$email'),
                      icon: const Icon(Icons.email_outlined),
                      label: const Text('Send an Email'),
                    ),
                  ),
                  _ContactHoverButton(
                    child: OutlinedButton.icon(
                      onPressed: () => _launchUrl(linkedInUrl),
                      icon: const Icon(Icons.business_center_outlined),
                      label: const Text('LinkedIn Profile'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
              Divider(color: colorScheme.outlineVariant),
              const SizedBox(height: 24),

              Text(
                'Based in India',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Designed & Built with Flutter',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '© ${DateTime.now().year} Saurabh Shani. All rights reserved.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactHoverButton extends StatefulWidget {
  const _ContactHoverButton({required this.child});

  final Widget child;

  @override
  State<_ContactHoverButton> createState() => _ContactHoverButtonState();
}

class _ContactHoverButtonState extends State<_ContactHoverButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
      },
      onExit: (_) {
        setState(() => _isHovered = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _isHovered ? -4 : 0, 0),
        child: AnimatedScale(
          scale: _isHovered ? 1.04 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}
