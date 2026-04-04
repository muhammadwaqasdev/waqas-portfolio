import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/resume_download.dart';
import '../../data/portfolio_data.dart';

class PortfolioPage extends ConsumerWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(portfolioProvider);

    return profileAsync.when(
      data: (profile) => _PortfolioView(profile: profile),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Unable to load profile data.\n$error'),
          ),
        ),
      ),
    );
  }
}

class _PortfolioView extends StatelessWidget {
  const _PortfolioView({required this.profile});

  final PortfolioData profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<PortfolioPalette>()!;
    final isWide = MediaQuery.sizeOf(context).width >= 920;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8F2EA),
                  Color(0xFFF5EBDD),
                  Color(0xFFF1E0CF),
                ],
              ),
            ),
          ),
          Positioned(
            top: -140,
            right: -80,
            child: _BlurOrb(color: palette.accentSoft.withValues(alpha: 0.65)),
          ),
          Positioned(
            top: 360,
            left: -80,
            child: _BlurOrb(
              color: palette.deep.withValues(alpha: 0.10),
              size: 240,
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: _TopBar(
                      name: profile.name,
                      onExperienceTap: () => context.go('/experience'),
                      onProjectsTap: profile.projects.isEmpty
                          ? null
                          : () => context.go('/projects'),
                      onLinkedInTap: () => _launch(profile.linkedinUrl),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: _HeroSection(profile: profile),
                                  ),
                                  const SizedBox(width: 26),
                                  Expanded(
                                    flex: 5,
                                    child: _IdentityCard(profile: profile),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  _HeroSection(profile: profile),
                                  const SizedBox(height: 24),
                                  _IdentityCard(profile: profile),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 26, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _StatCard(
                              label: 'Experience',
                              value: profile.yearsExperience,
                            ),
                            _StatCard(
                              label: 'Current Role',
                              value: profile.experience.first.role,
                            ),
                            _StatCard(
                              label: 'Location',
                              value: profile.location,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _SectionCard(
                                      eyebrow: 'Summary',
                                      title:
                                          'Engineering calm, modern digital products that feel sharp and useful.',
                                      child: Text(
                                        profile.summary,
                                        style: theme.textTheme.bodyLarge,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    child: _SectionCard(
                                      eyebrow: 'Top Skills',
                                      title:
                                          'A focused stack built around mobile quality and product velocity.',
                                      child: Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: profile.topSkills
                                            .map(
                                              (skill) =>
                                                  Chip(label: Text(skill)),
                                            )
                                            .toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  _SectionCard(
                                    eyebrow: 'Summary',
                                    title:
                                        'Engineering calm, modern digital products that feel sharp and useful.',
                                    child: Text(
                                      profile.summary,
                                      style: theme.textTheme.bodyLarge,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  _SectionCard(
                                    eyebrow: 'Top Skills',
                                    title:
                                        'A focused stack built around mobile quality and product velocity.',
                                    child: Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: profile.topSkills
                                          .map(
                                            (skill) => Chip(label: Text(skill)),
                                          )
                                          .toList(),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                if (profile.projects.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1180),
                          child: _SectionCard(
                            eyebrow: 'Projects',
                            title: 'Selected work and product implementations.',
                            action: TextButton(
                              onPressed: () => context.go('/projects'),
                              child: const Text('View projects'),
                            ),
                            child: Wrap(
                              spacing: 18,
                              runSpacing: 18,
                              children: profile.projects
                                  .take(2)
                                  .map((item) => _ProjectCard(item: item))
                                  .toList(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: _SectionCard(
                          eyebrow: 'Experience',
                          title: 'Career path and recent roles.',
                          action: TextButton(
                            onPressed: () => context.go('/experience'),
                            child: const Text('View full timeline'),
                          ),
                          child: Column(
                            children: profile.experience
                                .take(3)
                                .map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 18),
                                    child: _ExperienceTile(item: item),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _SectionCard(
                                      eyebrow: 'Certifications',
                                      title:
                                          'Recent learning and certifications.',
                                      child: Column(
                                        children: profile.certifications
                                            .map(
                                              (item) =>
                                                  _SimpleBullet(text: item),
                                            )
                                            .toList(),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    child: _SectionCard(
                                      eyebrow: 'Education',
                                      title: 'Academic background.',
                                      child: Column(
                                        children: profile.education
                                            .map(
                                              (item) => Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 18,
                                                ),
                                                child: _EducationTile(
                                                  item: item,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  _SectionCard(
                                    eyebrow: 'Certifications',
                                    title:
                                        'Recent learning and certifications.',
                                    child: Column(
                                      children: profile.certifications
                                          .map(
                                            (item) => _SimpleBullet(text: item),
                                          )
                                          .toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  _SectionCard(
                                    eyebrow: 'Education',
                                    title: 'Academic background.',
                                    child: Column(
                                      children: profile.education
                                          .map(
                                            (item) => Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 18,
                                              ),
                                              child: _EducationTile(item: item),
                                            ),
                                          )
                                          .toList(),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: _ContactBand(profile: profile),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _launch(String rawUrl) async {
    final uri = Uri.parse(rawUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class _BlurOrb extends StatelessWidget {
  const _BlurOrb({required this.color, this.size = 320});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.name,
    required this.onExperienceTap,
    required this.onProjectsTap,
    required this.onLinkedInTap,
  });

  final String name;
  final VoidCallback onExperienceTap;
  final VoidCallback? onProjectsTap;
  final VoidCallback onLinkedInTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0x22FFFFFF)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 40,
                offset: Offset(0, 18),
              ),
            ],
          ),
          child: Row(
            children: [
              Text(name, style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              TextButton(
                onPressed: onExperienceTap,
                child: const Text('Experience'),
              ),
              if (onProjectsTap != null) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: onProjectsTap,
                  child: const Text('Projects'),
                ),
              ],
              const SizedBox(width: 8),
              FilledButton.tonal(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFECD7C2),
                  foregroundColor: const Color(0xFF171513),
                ),
                onPressed: onLinkedInTap,
                child: const Text('LinkedIn'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.profile});

  final PortfolioData profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 920;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 700),
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2A28),
              borderRadius: BorderRadius.circular(36),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x24000000),
                  blurRadius: 44,
                  offset: Offset(0, 22),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    profile.headline,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: const Color(0xFFF9F3EA),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  profile.heroTitle,
                  style:
                      (wide
                              ? theme.textTheme.displayLarge
                              : theme.textTheme.displayMedium)
                          ?.copyWith(color: const Color(0xFFF9F3EA)),
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Text(
                    profile.summary.split('\n\n').first,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFFD8CEC3),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFB85C38),
                      ),
                      onPressed: () => _PortfolioView._launch(
                        _buildWhatsAppUrl(profile.whatsAppNumber),
                      ),
                      child: const Text('WhatsApp me'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0x4DFFFFFF)),
                      ),
                      onPressed: () =>
                          _PortfolioView._launch('mailto:${profile.email}'),
                      child: const Text('Email me'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0x4DFFFFFF)),
                      ),
                      onPressed: _handleResumeDownload,
                      child: const Text('Download Resume'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _MiniBadge(label: profile.experience.first.role),
              _MiniBadge(label: profile.location),
              _MiniBadge(label: '${profile.projects.length} Projects'),
            ],
          ),
        ],
      ),
    );
  }

  String _buildWhatsAppUrl(String phone) {
    final sanitized = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return 'https://wa.me/$sanitized';
  }

  Future<void> _handleResumeDownload() async {
    await downloadResume();
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: const Color(0x1F171513)),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard({required this.profile});

  final PortfolioData profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFFCF7), Color(0xFFF1E5D8)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        profile.photoUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFFB85C38),
                            alignment: Alignment.center,
                            child: const Text(
                              'MW',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -1.5,
                              ),
                            ),
                          );
                        },
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              const Color(0xFF171513).withValues(alpha: 0.08),
                              const Color(0xFF171513).withValues(alpha: 0.38),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(profile.name, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                profile.experience.first.role,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: const Color(0xFFB85C38),
                ),
              ),
              const SizedBox(height: 22),
              _ContactRow(label: 'Email', value: profile.email),
              const SizedBox(height: 14),
              _ContactRow(label: 'Phone', value: profile.phone),
              const SizedBox(height: 14),
              _ContactRow(label: 'Location', value: profile.location),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 72,
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
        Expanded(child: Text(value, style: theme.textTheme.titleMedium)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFFCF8), Color(0xFFF2E7DB)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 10),
                Text(value, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.eyebrow,
    required this.title,
    required this.child,
    this.action,
  });

  final String eyebrow;
  final String title;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eyebrow.toUpperCase(),
              style: theme.textTheme.labelLarge?.copyWith(
                color: const Color(0xFFB85C38),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(title, style: theme.textTheme.headlineMedium),
                ),
                if (action != null) action!,
              ],
            ),
            const SizedBox(height: 24),
            child,
          ],
        ),
      ),
    );
  }
}

class _ExperienceTile extends StatelessWidget {
  const _ExperienceTile({required this.item});

  final ExperienceItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 8),
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: Color(0xFFB85C38),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.period, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text(item.role, style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(item.company, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                '${item.location} • ${item.duration}',
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EducationTile extends StatelessWidget {
  const _EducationTile({required this.item});

  final EducationItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.institution, style: theme.textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(item.degree, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 6),
        Text(item.period, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.item});

  final ProjectItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      child: Card(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFFCF7), Color(0xFFF1E7DB)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2A28).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    'Selected Project',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFFB85C38),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(item.title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(
                  item.summary,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: item.stack
                      .map((tech) => Chip(label: Text(tech)))
                      .toList(),
                ),
                if (item.link != null && item.link!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => _PortfolioView._launch(item.link!),
                    child: const Text('Open project'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SimpleBullet extends StatelessWidget {
  const _SimpleBullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _ContactBand extends StatelessWidget {
  const _ContactBand({required this.profile});

  final PortfolioData profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: const Color(0xFF1E2A28),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Let’s build the next generation of mobile experiences.',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'I work on Flutter applications, AI integration, cloud-ready systems, and scalable mobile engineering.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: const Color(0xFFD8CEC3),
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFB85C38),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => _PortfolioView._launch(
                    'https://wa.me/${profile.whatsAppNumber}',
                  ),
                  child: const Text('Start a conversation'),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0x4DFFFFFF)),
                  ),
                  onPressed: _handleResumeDownload,
                  child: const Text('Download Resume'),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0x4DFFFFFF)),
                  ),
                  onPressed: () => _PortfolioView._launch(profile.linkedinUrl),
                  child: const Text('Open LinkedIn'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleResumeDownload() async {
    await downloadResume();
  }
}
