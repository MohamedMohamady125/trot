import 'package:campus_api/campus_api.dart';
import 'package:campusconnect/core/error/api_error.dart';
import 'package:campusconnect/design_system/components/empty_state.dart';
import 'package:campusconnect/design_system/components/skeletons/skeletons.dart';
import 'package:campusconnect/design_system/material.dart';
import 'package:campusconnect/design_system/theme/app_tokens.dart';
import 'package:campusconnect/features/tutoring/data/tutoring_repository.dart';
import 'package:campusconnect/features/tutoring/presentation/tutor_search_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The caller's own active offerings (QA #10: the tutors tab was read-only —
/// a student had no way to list themselves).
final AutoDisposeFutureProvider<List<OfferingResponse>> myOfferingsProvider =
    FutureProvider.autoDispose<List<OfferingResponse>>(
      (ref) => ref.watch(tutoringRepositoryProvider).myOfferings(),
    );

/// Terms a student can claim they took the course — current year back a few.
List<String> offeringTerms() {
  final year = DateTime.now().year;
  return [
    for (var y = year; y >= year - 3; y--)
      for (final season in const ['fall', 'summer', 'spring']) '$y-$season',
  ];
}

/// Grades good enough to tutor with (mirrors the API's Grade enum).
const kOfferingGrades = <(String, OfferingCreateRequestGradeReceivedEnum)>[
  ('A+', OfferingCreateRequestGradeReceivedEnum.aPlus),
  ('A', OfferingCreateRequestGradeReceivedEnum.A),
  ('A-', OfferingCreateRequestGradeReceivedEnum.A_),
  ('B+', OfferingCreateRequestGradeReceivedEnum.bPlus),
  ('B', OfferingCreateRequestGradeReceivedEnum.B),
  ('B-', OfferingCreateRequestGradeReceivedEnum.B_),
];

/// "Become a tutor": list + remove my offerings and add a new one.
class MyOfferingsScreen extends ConsumerStatefulWidget {
  const MyOfferingsScreen({super.key});

  @override
  ConsumerState<MyOfferingsScreen> createState() => _MyOfferingsScreenState();
}

class _MyOfferingsScreenState extends ConsumerState<MyOfferingsScreen> {
  final _course = TextEditingController();
  final _blurb = TextEditingController();
  CourseResponse? _picked;
  String _term = offeringTerms().first;
  (String, OfferingCreateRequestGradeReceivedEnum) _grade =
      kOfferingGrades.first;
  bool _submitting = false;

  @override
  void dispose() {
    _course.dispose();
    _blurb.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final course = _picked;
    if (course == null) return;
    setState(() => _submitting = true);
    try {
      await ref
          .read(tutoringRepositoryProvider)
          .createOffering(
            courseId: course.id,
            termTaken: _term,
            gradeReceived: _grade.$2,
            blurb: _blurb.text.trim().isEmpty ? null : _blurb.text.trim(),
          );
      if (!mounted) return;
      setState(() {
        _picked = null;
        _course.clear();
        _blurb.clear();
      });
      ref.invalidate(myOfferingsProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You're listed for ${course.code}.")),
      );
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(apiErrorMessage(e))));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _remove(OfferingResponse offering) async {
    try {
      await ref.read(tutoringRepositoryProvider).deleteOffering(offering.id);
      ref.invalidate(myOfferingsProvider);
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(apiErrorMessage(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colors = context.colors;
    final offerings = ref.watch(myOfferingsProvider);
    final query = _course.text.trim();
    final suggestions = _picked == null && query.isNotEmpty
        ? ref.watch(courseSuggestionsProvider(query)).valueOrNull
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Tutor profile')),
      body: ListView(
        padding: EdgeInsets.all(tokens.space4),
        children: [
          Text('ADD A COURSE', style: context.text.labelSmall),
          SizedBox(height: tokens.space2),
          TextField(
            controller: _course,
            onChanged: (_) => setState(() => _picked = null),
            decoration: InputDecoration(
              hintText: 'Course code — e.g. CS140',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _picked != null
                  ? Icon(Icons.check_circle, color: tokens.success)
                  : null,
            ),
          ),
          if (suggestions != null)
            ...suggestions
                .take(5)
                .map(
                  (c) => ListTile(
                    dense: true,
                    title: Text('${c.code} — ${c.title}'),
                    onTap: () => setState(() {
                      _picked = c;
                      _course.text = c.code;
                    }),
                  ),
                ),
          SizedBox(height: tokens.space3),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _term,
                  decoration: const InputDecoration(labelText: 'Term taken'),
                  items: [
                    for (final t in offeringTerms())
                      DropdownMenuItem(value: t, child: Text(t)),
                  ],
                  onChanged: (v) => setState(() => _term = v ?? _term),
                ),
              ),
              SizedBox(width: tokens.space3),
              Expanded(
                child:
                    DropdownButtonFormField<
                      (String, OfferingCreateRequestGradeReceivedEnum)
                    >(
                      initialValue: _grade,
                      decoration: const InputDecoration(labelText: 'Grade'),
                      items: [
                        for (final g in kOfferingGrades)
                          DropdownMenuItem(value: g, child: Text(g.$1)),
                      ],
                      onChanged: (v) => setState(() => _grade = v ?? _grade),
                    ),
              ),
            ],
          ),
          SizedBox(height: tokens.space3),
          TextField(
            controller: _blurb,
            maxLength: 280,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Blurb (optional)',
              hintText: 'What can you help with?',
            ),
          ),
          SizedBox(height: tokens.space2),
          FilledButton(
            onPressed: _picked == null || _submitting ? null : _submit,
            child: Text(_submitting ? 'Listing…' : 'List me as a tutor'),
          ),
          SizedBox(height: tokens.space6),
          Text('MY COURSES', style: context.text.labelSmall),
          SizedBox(height: tokens.space2),
          switch (offerings) {
            AsyncData(:final value) when value.isEmpty => const EmptyState(
              icon: Icons.school_outlined,
              title: 'Not tutoring yet',
              body:
                  'Add a course you aced — students searching it will '
                  'find you.',
            ),
            AsyncData(:final value) => Column(
              children: [
                for (final o in value)
                  Card(
                    margin: EdgeInsets.only(bottom: tokens.space2),
                    child: ListTile(
                      title: Text('${o.course.code} — ${o.course.title}'),
                      subtitle: Text(
                        '${o.gradeReceived} · ${o.termTaken}'
                        '${o.blurb == null ? '' : '\n${o.blurb}'}',
                      ),
                      isThreeLine: o.blurb != null,
                      trailing: IconButton(
                        tooltip: 'Stop tutoring ${o.course.code}',
                        icon: Icon(Icons.delete_outline, color: colors.error),
                        onPressed: () => _remove(o),
                      ),
                    ),
                  ),
              ],
            ),
            AsyncError() => EmptyState(
              icon: Icons.cloud_off,
              title: "Couldn't load your courses",
              body: 'Check your connection and try again.',
              actionLabel: 'Retry',
              onAction: () => ref.invalidate(myOfferingsProvider),
            ),
            _ => const ListRowSkeleton(),
          },
        ],
      ),
    );
  }
}
