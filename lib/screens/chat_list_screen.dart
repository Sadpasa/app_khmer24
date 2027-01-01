import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_data.dart';
import '../providers/auth_provider.dart';
import 'chat_room_screen.dart';
import 'login_screen.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('សារ')),
      body: user == null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.chat_bubble_outline, size: 64),
                  const SizedBox(height: 8),
                  const Text('សូមចូលគណនីដើម្បីមើលសាររបស់អ្នក'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => ensureLoggedIn(context, ref),
                    child: const Text('ចូលគណនី'),
                  ),
                ],
              ),
            )
          : ListView.separated(
              itemCount: mockChats.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final c = mockChats[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(Icons.person,
                        color: scheme.onPrimaryContainer),
                  ),
                  title: Text(c.name),
                  subtitle: Text(c.lastMessage, maxLines: 1),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(c.time, style: const TextStyle(fontSize: 11)),
                      const SizedBox(height: 4),
                      if (c.unread > 0)
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.red,
                          child: Text(
                            '${c.unread}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ChatRoomScreen(name: c.name),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
