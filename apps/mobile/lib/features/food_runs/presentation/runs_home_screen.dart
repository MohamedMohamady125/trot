import 'dart:async' show unawaited;

import 'package:campusconnect/design_system/components/pressable.dart';
import 'package:campusconnect/design_system/material.dart';
import 'package:campusconnect/design_system/theme/app_motion.dart';
import 'package:campusconnect/design_system/theme/app_text_styles.dart';
import 'package:campusconnect/design_system/theme/app_tokens.dart';
import 'package:campusconnect/features/food_runs/presentation/my_runs_screen.dart';
import 'package:campusconnect/features/food_runs/presentation/runs_feed_screen.dart';
import 'package:campusconnect/features/notifications/presentation/notification_bell.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The Runs home: hosts the open-runs feed and the user's own runs behind a
/// single bottom-nav tab, switched by a Feed | My Runs segment.
///
/// Why a segment, not two tabs: with Marketplace, Tutoring and Chats all
/// enabled the bottom nav reaches its Material 3 ceiling of five destinations
/// (Runs · Market · Tutors · Chats · Profile). Folding "My Runs" in here keeps
/// the dasher's own runs one tap away (Fitts's Law — in the thumb zone) while
/// freeing the tab slot the full-feature layout needs.
///
/// Both children keep their own Scaffold, so each segment's FAB and list logic
/// is untouched; the IndexedStack only ever renders the active child's FAB.
class RunsHomeScreen extends ConsumerStatefulWidget {
  const RunsHomeScreen({super.key});

  @override
  ConsumerState<RunsHomeScreen> createState() => _RunsHomeScreenState();
}

enum _RunsSegment { feed, mine }

class _RunsHomeScreenState extends ConsumerState<RunsHomeScreen> {
  _RunsSegment _segment = _RunsSegment.feed;

  void _select(_RunsSegment next) {
    if (next == _segment) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() => _segment = next);
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final onFeed = _segment == _RunsSegment.feed;

    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                tokens.space4,
                tokens.space4,
                tokens.space4,
                tokens.space3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        onFeed ? 'Food Runs' : 'My Runs',
                        style: AppTextStyles.displayMedium,
                      ),
                      const Spacer(),
                      const NotificationBell(),
                    ],
                  ),
                  SizedBox(height: tokens.space3),
                  _SegmentBar(selected: _segment, onSelected: _select),
                ],
              ),
            ),
          ),
          Expanded(
            // IndexedStack keeps both built so switching back is instant and
            // each child's scroll + fetch state survives (My Runs re-syncs on
            // its own init; the feed keeps its position).
            child: IndexedStack(
              index: onFeed ? 0 : 1,
              children: const [
                RunsFeedScreen(embedded: true),
                MyRunsScreen(embedded: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Feed | My Runs stadium pills — same custom style as the My Runs
/// Active/Past filter, so the two switchers read as one system (Similarity).
class _SegmentBar extends StatelessWidget {
  const _SegmentBar({required this.selected, required this.onSelected});

  final _RunsSegment selected;
  final ValueChanged<_RunsSegment> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    const options = <(_RunsSegment, String)>[
      (_RunsSegment.feed, 'Feed'),
      (_RunsSegment.mine, 'My Runs'),
    ];
    return Row(
      children: [
        for (final (value, label) in options)
          Padding(
            padding: EdgeInsets.only(right: tokens.space2),
            child: _SegmentPill(
              label: label,
              selected: selected == value,
              onTap: () => onSelected(value),
            ),
          ),
      ],
    );
  }
}

class _SegmentPill extends StatelessWidget {
  const _SegmentPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.resolve(context, AppMotion.micro),
          curve: AppMotion.emphasized,
          // ≥48dp tall so the pill clears the tap-target a11y guideline.
          constraints: const BoxConstraints(minHeight: 48),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            horizontal: tokens.space4,
            vertical: tokens.space2 + 2,
          ),
          decoration: ShapeDecoration(
            color: selected ? colors.primary : colors.surface,
            shape: StadiumBorder(
              side: selected
                  ? BorderSide.none
                  : BorderSide(color: colors.outlineVariant),
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: context.text.labelMedium?.copyWith(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? Colors.white : colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
