import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/portfolio_data.dart';

class ProjectsPage extends ConsumerWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(portfolioProvider);

    return profileAsync.when(
      data: (profile) => _ProjectsView(profile: profile),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Unable to load projects.\n$error'),
          ),
        ),
      ),
    );
  }
}

class _ProjectsView extends StatelessWidget {
  const _ProjectsView({required this.profile});

  final PortfolioData profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
        leading: IconButton(
          onPressed: () => context.go('/'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF7F1E8), Color(0xFFF2E9DE)],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: profile.projects.isEmpty
                  ? const Center(child: Text('No projects added yet.'))
                  : SingleChildScrollView(
                      child: Wrap(
                        spacing: 18,
                        runSpacing: 18,
                        children: profile.projects
                            .map(
                              (item) => SizedBox(
                                width: 360,
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(22),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item.title,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          item.summary,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyLarge,
                                        ),
                                        const SizedBox(height: 16),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: item.stack
                                              .map(
                                                (tech) =>
                                                    Chip(label: Text(tech)),
                                              )
                                              .toList(),
                                        ),
                                        if (item.link != null &&
                                            item.link!.isNotEmpty) ...[
                                          const SizedBox(height: 16),
                                          TextButton(
                                            onPressed: () =>
                                                _launch(item.link!),
                                            child: const Text('Open project'),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  static Future<void> _launch(String rawUrl) async {
    final uri = Uri.parse(rawUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
