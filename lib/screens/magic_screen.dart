import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../widgets/inputs/text_input.dart';
import '../widgets/messages_list_widget.dart';
import '../widgets/videos_list_widget.dart';

class MagicScreen extends HookWidget {
  const MagicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useTabController(initialLength: 2);
    return Scaffold(
      appBar: AppBar(title: TextInput(hintText: 'Enter YouTube URL')),
      body: Column(
        children: [
          AspectRatio(aspectRatio: 16 / 9, child: Container(color: Colors.red)),
          TabBar(
            controller: controller,
            tabs: ['Videos', 'Messages'].map((e) => Tab(text: e)).toList(),
          ),
          Expanded(
            child: SafeArea(
              child: TabBarView(
                controller: controller,
                children: const [VideosListWidget(), MessagesListWidget()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
