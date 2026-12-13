import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/config/mkissa_config_provider.dart';
import '../../../theme/app_colors.dart';
import '../../auth/services/token_manager.dart';
import '../../auth/widgets/cloudflare_verification_dialog.dart';
import '../../home/services/anime_repository.dart';
import '../../player/services/decryptor.dart';

class ApiPlaygroundScreen extends StatefulWidget {
  const ApiPlaygroundScreen({super.key});

  @override
  State<ApiPlaygroundScreen> createState() => _ApiPlaygroundScreenState();
}

enum _TestStatus { idle, running, success, error }

class _EndpointState {
  _TestStatus status = _TestStatus.idle;
  int? latencyMs;
  String? output;
  bool expanded = true;
}

class _ApiPlaygroundScreenState extends State<ApiPlaygroundScreen> {
  final TextEditingController _showIdController =
      TextEditingController(text: '6a6d61324fedeb8dc12c7575');
  final TextEditingController _episodeController =
      TextEditingController(text: '1');

  final Map<String, _EndpointState> _states = {};
  bool _runningAll = false;
  String _filter = 'All';

  late final List<
      ({
        String id,
        String tag,
        Color tagColor,
        String title,
        String subtitle,
        Future<String> Function() run,
      })> _endpoints = [
    (
      id: 'config',
      tag: 'CONFIG',
      tagColor: const Color(0xFF3B82F6),
      title: '1. Config Discovery',
      subtitle: 'MkissaConfigProvider.getConfig(forceRefresh: true)',
      run: () async {
        final cfg = await MkissaConfigProvider.getConfig(forceRefresh: true);
        return const JsonEncoder.withIndent('  ').convert({
          'buildId': cfg.buildId,
          'lane': cfg.lane,
          'epochMs': cfg.epochMs,
          'bootPrefix': cfg.bootPrefix,
          'joinDelimiter': cfg.joinDelimiter,
          'parts': cfg.parts,
        });
      },
    ),
    (
      id: 'bootstrap',
      tag: 'CRYPTO',
      tagColor: const Color(0xFF8B5CF6),
      title: '2. Crypto Bootstrap',
      subtitle: 'Decryptor.getBootstrap(forceRefresh: true)',
      run: () async {
        final token = TokenManager.getAccessToken();
        final boot = await Decryptor.getBootstrap(
          authToken: token,
          forceRefresh: true,
        );
        return const JsonEncoder.withIndent('  ').convert({
          'epoch': boot.epoch,
          'epochMs': boot.epochMs,
          'switchAt': boot.switchAt,
          'k': boot.k,
          'partB': boot.partB,
        });
      },
    ),
    (
      id: 'browse',
      tag: 'GRAPHQL',
      tagColor: const Color(0xFFEC4899),
      title: '3. Browse Anime',
      subtitle: 'AnimeRepository.fetchAnimeList(limit: 5, page: 1)',
      run: () async {
        final res = await AnimeRepository.fetchAnimeList(limit: 5, page: 1);
        return 'Count: ${res.shows.length}\nFirst: ${res.shows.isNotEmpty ? res.shows.first.name : 'none'}';
      },
    ),
    (
      id: 'topRanked',
      tag: 'GRAPHQL',
      tagColor: const Color(0xFFEC4899),
      title: '4. Top Ranked',
      subtitle: 'AnimeRepository.fetchTopRankedAnime(size: 5)',
      run: () async {
        final list = await AnimeRepository.fetchTopRankedAnime(size: 5);
        return 'Count: ${list.length}\nFirst: ${list.isNotEmpty ? list.first.name : 'none'}';
      },
    ),
    (
      id: 'community',
      tag: 'GRAPHQL',
      tagColor: const Color(0xFFEC4899),
      title: '5. Community Picks',
      subtitle: 'AnimeRepository.fetchCommunityPicks(size: 5)',
      run: () async {
        final list = await AnimeRepository.fetchCommunityPicks(size: 5);
        return 'Count: ${list.length}\nFirst: ${list.isNotEmpty ? list.first.name : 'none'}';
      },
    ),
    (
      id: 'detail',
      tag: 'GRAPHQL',
      tagColor: const Color(0xFFEC4899),
      title: '6. Anime Detail',
      subtitle: 'AnimeRepository.fetchAnimeDetail(showId)',
      run: () async {
        final showId = _showIdController.text.trim();
        final detail = await AnimeRepository.fetchAnimeDetail(showId);
        return 'Title: ${detail.name}\nEpisodes: ${detail.episodeCount ?? 0}';
      },
    ),
    (
      id: 'episode',
      tag: 'STREAM',
      tagColor: const Color(0xFF10B981),
      title: '7. Episode Streams',
      subtitle: 'AnimeRepository.fetchEpisodeStreams(showId, episode)',
      run: () async {
        final showId = _showIdController.text.trim();
        final ep = _episodeController.text.trim();
        final res = await AnimeRepository.fetchEpisodeStreams(
          showId: showId,
          episodeString: ep,
          translationType: 'sub',
          authToken: TokenManager.getAccessToken(),
        );
        return 'Streams: ${res.streams.length}\nFirst: ${res.streams.isNotEmpty ? '${res.streams.first.sourceName} (${res.streams.first.url})' : 'none'}';
      },
    ),
  ];

  @override
  void dispose() {
    _showIdController.dispose();
    _episodeController.dispose();
    super.dispose();
  }

  Future<void> _runOne(
    ({
      String id,
      String tag,
      Color tagColor,
      String title,
      String subtitle,
      Future<String> Function() run,
    }) ep,
  ) async {
    final state = _states.putIfAbsent(ep.id, () => _EndpointState());
    setState(() {
      state.status = _TestStatus.running;
      state.latencyMs = null;
      state.output = null;
    });

    final sw = Stopwatch()..start();
    try {
      final result = await ep.run();
      sw.stop();
      if (!mounted) return;
      setState(() {
        state.status = _TestStatus.success;
        state.latencyMs = sw.elapsedMilliseconds;
        state.output = result;
        state.expanded = true;
      });
    } catch (e) {
      sw.stop();
      if (!mounted) return;
      setState(() {
        state.status = _TestStatus.error;
        state.latencyMs = sw.elapsedMilliseconds;
        state.output = e.toString();
        state.expanded = true;
      });
    }
  }

  Future<void> _runAll() async {
    if (_runningAll) return;
    setState(() => _runningAll = true);
    for (final ep in _endpoints) {
      await _runOne(ep);
    }
    if (mounted) setState(() => _runningAll = false);
  }

  @override
  Widget build(BuildContext context) {
    final visibleEndpoints = _endpoints.where((ep) {
      final st = _states[ep.id]?.status ?? _TestStatus.idle;
      if (_filter == 'Passed') return st == _TestStatus.success;
      if (_filter == 'Failed') return st == _TestStatus.error;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppColors.ambientGlow, Colors.transparent],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Material(
                        color: Colors.white,
                        shape: const CircleBorder(),
                        elevation: 0,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF0F172A).withAlpha(10),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 16,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'API Playground',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.logoGradient,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withAlpha(60),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: _runningAll ? null : _runAll,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (_runningAll)
                                    const SizedBox(
                                      width: 14,
                                      height: 14,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  else
                                    const Icon(Icons.play_arrow_rounded,
                                        size: 18, color: Colors.white),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'Run All',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      // Filter Pills
                      Row(
                        children: ['All', 'Passed', 'Failed'].map((label) {
                          final selected = _filter == label;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GestureDetector(
                              onTap: () => setState(() => _filter = label),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 7),
                                decoration: BoxDecoration(
                                  gradient:
                                      selected ? AppColors.logoGradient : null,
                                  color: selected ? null : Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: selected
                                      ? null
                                      : Border.all(
                                          color: const Color(0xFFE2E8F0)),
                                  boxShadow: selected
                                      ? [
                                          BoxShadow(
                                            color:
                                                AppColors.primary.withAlpha(60),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Text(
                                  label,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : AppColors.textSecondary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 14),
                      // Parameters Card
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0F172A).withAlpha(10),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _showIdController,
                                style: const TextStyle(fontSize: 13),
                                decoration: const InputDecoration(
                                  labelText: 'Show ID',
                                  isDense: true,
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              width: 72,
                              child: TextField(
                                controller: _episodeController,
                                style: const TextStyle(fontSize: 13),
                                decoration: const InputDecoration(
                                  labelText: 'Ep',
                                  isDense: true,
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (visibleEndpoints.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(24),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Text(
                            'No $_filter endpoints yet. Run tests first.',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ...visibleEndpoints.map((ep) {
                        final st = _states[ep.id] ?? _EndpointState();
                        final Color badgeColor = switch (st.status) {
                          _TestStatus.idle => Colors.grey,
                          _TestStatus.running => Colors.blue,
                          _TestStatus.success => Colors.green,
                          _TestStatus.error => Colors.redAccent,
                        };
                        final String badgeText = switch (st.status) {
                          _TestStatus.idle => 'IDLE',
                          _TestStatus.running => 'RUNNING',
                          _TestStatus.success => 'OK (${st.latencyMs}ms)',
                          _TestStatus.error => 'ERR (${st.latencyMs}ms)',
                        };

                        return AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border:
                                  Border.all(color: const Color(0xFFE2E8F0)),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF0F172A).withAlpha(10),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: st.output == null
                                      ? null
                                      : () => setState(
                                          () => st.expanded = !st.expanded),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color: ep.tagColor
                                                        .withAlpha(25),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            6),
                                                  ),
                                                  child: Text(
                                                    ep.tag,
                                                    style: TextStyle(
                                                      color: ep.tagColor,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    ep.title,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          AppColors.textPrimary,
                                                      fontSize: 15,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              ep.subtitle,
                                              style: const TextStyle(
                                                color: AppColors.textSecondary,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: badgeColor.withAlpha(25),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          badgeText,
                                          style: TextStyle(
                                            color: badgeColor,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      IconButton(
                                        onPressed:
                                            st.status == _TestStatus.running
                                                ? null
                                                : () => _runOne(ep),
                                        icon: const Icon(
                                            Icons.play_circle_outline_rounded),
                                        color: AppColors.primary,
                                      ),
                                    ],
                                  ),
                                ),
                                if (st.output != null && st.expanded) ...[
                                  const SizedBox(height: 10),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF7F5FC),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 28),
                                          child: SelectableText(
                                            st.output!,
                                            style: TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 12,
                                              color:
                                                  st.status == _TestStatus.error
                                                      ? Colors.redAccent
                                                      : AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: InkWell(
                                            onTap: () {
                                              Clipboard.setData(ClipboardData(
                                                  text: st.output!));
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                      'Copied to clipboard'),
                                                  duration:
                                                      Duration(seconds: 1),
                                                ),
                                              );
                                            },
                                            child: const Icon(
                                              Icons.copy_rounded,
                                              size: 16,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (st.status == _TestStatus.error &&
                                      st.output!.contains('NEED_CAPTCHA')) ...[
                                    const SizedBox(height: 8),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: OutlinedButton.icon(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (ctx) =>
                                                CloudflareVerificationDialog(
                                              onTokenExtracted: (token) {
                                                Navigator.of(ctx).pop();
                                                _runOne(ep);
                                              },
                                              onDismiss: () =>
                                                  Navigator.of(ctx).pop(),
                                            ),
                                          );
                                        },
                                        icon: const Icon(
                                            Icons.verified_user_outlined,
                                            size: 16),
                                        label: const Text('Solve CAPTCHA'),
                                      ),
                                    ),
                                  ],
                                ],
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
