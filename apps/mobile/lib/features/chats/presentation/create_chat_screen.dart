import 'package:campusconnect/core/error/api_error.dart';
import 'package:campusconnect/design_system/material.dart';
import 'package:campusconnect/design_system/theme/app_tokens.dart';
import 'package:campusconnect/features/chats/data/chats_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Start a group (QA #11: only seeded/admin groups could exist — students
/// had no way to open "CS majors study hall" themselves).
class CreateChatScreen extends ConsumerStatefulWidget {
  const CreateChatScreen({super.key});

  @override
  ConsumerState<CreateChatScreen> createState() => _CreateChatScreenState();
}

class _CreateChatScreenState extends ConsumerState<CreateChatScreen> {
  final _name = TextEditingController();
  final _description = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    setState(() => _submitting = true);
    try {
      final chat = await ref
          .read(chatsRepositoryProvider)
          .create(
            name: name,
            description: _description.text.trim().isEmpty
                ? null
                : _description.text.trim(),
          );
      if (!mounted) return;
      // Straight into the new room — the creator is its owner.
      context.go('/chats/room/${chat.id}', extra: chat.name);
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

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(title: const Text('New group')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(tokens.space4),
          children: [
            TextField(
              controller: _name,
              maxLength: 80,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Group name',
                hintText: 'e.g. CS majors study hall',
              ),
            ),
            SizedBox(height: tokens.space3),
            TextField(
              controller: _description,
              maxLength: 300,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                hintText: "What's this group about?",
              ),
            ),
            SizedBox(height: tokens.space4),
            FilledButton(
              onPressed: _name.text.trim().isEmpty || _submitting
                  ? null
                  : _submit,
              child: Text(_submitting ? 'Creating…' : 'Create group'),
            ),
            SizedBox(height: tokens.space2),
            Text(
              "You'll be the group's owner — you can promote mods "
              'and moderate posts.',
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
