import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_providers.dart';

const _kIconBox = Size(48, 48);
const double _kLangChip = 40;
const double _kLangGap = 8;

class QuickSettingsPopover extends ConsumerStatefulWidget {
  final LayerLink link;
  const QuickSettingsPopover({super.key, required this.link});

  @override
  ConsumerState<QuickSettingsPopover> createState() => _QuickSettingsPopoverState();
}

class _QuickSettingsPopoverState extends ConsumerState<QuickSettingsPopover> {
  final LayerLink _langLink = LayerLink();
  OverlayEntry? _langOverlay;

  @override
  void dispose() {
    _hideLang();
    super.dispose();
  }

  void _hideLang() {
    _langOverlay?.remove();
    _langOverlay = null;
  }

  void _toggleLang(BuildContext context) {
    if (_langOverlay != null) {
      _hideLang();
      return;
    }

    final locale = ref.read(localeProvider);
    final db = ref.read(databaseProvider);

    final stripWidth = _kLangChip * 2 + _kLangGap;
    final dy = (_kIconBox.height - _kLangChip) / 2 - 1;

    const extraShiftX = 6.0;

    _langOverlay = OverlayEntry(
      builder: (ctx) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _hideLang,
            ),
          ),
          CompositedTransformFollower(
            link: _langLink,
            showWhenUnlinked: false,
            offset: Offset(-(stripWidth + 12 + extraShiftX), dy),
            child: Material(
              type: MaterialType.transparency,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline.withOpacity(.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _LangChip(
                      label: 'EN',
                      selected: locale.languageCode == 'en',
                      onTap: () async {
                        ref.read(audioHubProvider).playClick();
                        await db.updateLanguage('en');
                        ref.read(localeProvider.notifier).setLang('en');
                        _hideLang();
                      },
                    ),
                    const SizedBox(width: _kLangGap),
                    _LangChip(
                      label: 'PL',
                      selected: locale.languageCode == 'pl',
                      onTap: () async {
                        ref.read(audioHubProvider).playClick();
                        await db.updateLanguage('pl');
                        ref.read(localeProvider.notifier).setLang('pl');
                        _hideLang();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_langOverlay!);
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final hub = ref.watch(audioHubProvider);

    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return CompositedTransformFollower(
      link: widget.link,
      offset: const Offset(0, 40),
      showWhenUnlinked: false,
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withOpacity(.97),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(.2),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: _kIconBox.width,
                height: _kIconBox.height,
                child: IconButton(
                  icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                  onPressed: () async {
                    await ref.read(themeModeProvider.notifier).toggle();
                    ref.read(audioHubProvider).playClick();
                    if (mounted) setState(() {});
                  },
                ),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: _kIconBox.width,
                    height: _kIconBox.height,
                    child: IconButton(
                      onPressed: () async {
                        await ref.read(audioHubProvider).toggleMusic();
                        ref.read(audioHubProvider).playClick();
                        if (mounted) setState(() {});
                      },
                      icon: const Icon(Icons.music_note),
                    ),
                  ),
                  if (hub.musicMuted)
                    Transform.rotate(
                      angle: .8,
                      child: Container(width: 24, height: 2.6, color: Colors.red),
                    ),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: _kIconBox.width,
                    height: _kIconBox.height,
                    child: IconButton(
                      onPressed: () async {
                        await ref.read(audioHubProvider).toggleSound();
                        ref.read(audioHubProvider).playClick();
                        if (mounted) setState(() {});
                      },
                      icon: const Icon(Icons.volume_up),
                    ),
                  ),
                  if (hub.soundMuted)
                    Transform.rotate(
                      angle: .8,
                      child: Container(width: 24, height: 2.6, color: Colors.red),
                    ),
                ],
              ),
              CompositedTransformTarget(
                link: _langLink,
                child: SizedBox(
                  width: _kIconBox.width,
                  height: _kIconBox.height,
                  child: IconButton(
                    onPressed: () => _toggleLang(context),
                    icon: const Icon(Icons.language),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _LangChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ClipOval(
        child: Container(
          width: _kLangChip,
          height: _kLangChip,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? Colors.red : Colors.transparent,
              width: 2,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: selected
                  ? Colors.red
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
