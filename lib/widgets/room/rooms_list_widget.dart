import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/extensions.dart';
import '../../config/theme.dart' show ColorConstants;
import '../../providers/socket_provider.dart';

class RoomsListWidget extends ConsumerWidget {
  const RoomsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rooms = ref.watch(socketProvider.select((state) => state.rooms));
    // final users = ref.watch(socketProvider.select((state) => state.users));
    return rooms.isEmpty
        ? Center(child: Text('No rooms available now!'))
        : ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.all(16).copyWith(top: 8),
          itemBuilder:
              (_, i) => TextButton(
                onPressed:
                    () =>
                        ref.read(socketProvider.notifier).joinRoom(rooms[i].id),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        offset: Offset(0, 2),
                        color: Colors.black.withAlpha(25),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              rooms[i].name,
                              style: context.textTheme.bodyMedium?.copyWith(
                                height: 1,
                                fontWeight: FontWeight.w600,
                                color: ColorConstants.primary,
                              ),
                            ),
                          ),
                          Text(
                            '02:00 PM',
                            style: context.textTheme.labelSmall?.copyWith(
                              height: 1,
                              fontSize: 10,
                              color: ColorConstants.textColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Host: Ayub Alam',
                              style: context.textTheme.labelSmall?.copyWith(
                                height: 1,
                                fontStyle: FontStyle.italic,
                                color: ColorConstants.textColor,
                              ),
                            ),
                          ),
                          Text(
                            '${rooms[i].users.length} Members',
                            style: context.textTheme.labelSmall?.copyWith(
                              height: 1,
                              fontSize: 10,
                              color: ColorConstants.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          separatorBuilder: (_, i) => const SizedBox(height: 12),
          itemCount: rooms.length,
        );
  }
}
