import 'package:flutter/material.dart';

import '../../config/extensions.dart';
import '../../config/theme.dart';

class StartupWidget extends StatelessWidget {
  final Widget widget;
  const StartupWidget({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.primary,
      body: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,
        children: [
          widget,
          Positioned(
            bottom: 30,
            child: Column(
              children: [
                Text('STUDY2OOL', style: context.headlineSmall),
                const SizedBox(height: 2),
                Text('Your Future Starts Here!'.toUpperCase()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// "Study2ool – Your Gateway to Global Education & Career Success!" 🚀📚
// "Study2ool – Empowering Your Future, One Lesson at a Time!" 🎓✨
// "Study2ool – Learn. Prepare. Succeed." 🎯📚
// "Study2ool – The Right Tool for Your Education & Future!" 🔧🎓
// "Study2ool – The Ultimate Tool for Learning, Growth & Success!" 🎓🔧✨
// "Study2ool – The Ultimate Tool for Learning and Success!" 🎓🔧🚀
// "Study2ool – The Ultimate Tool for Learning, Preparing, and Achieving!" 🎓🔧🌟
// "Study2ool – Your Pathway to Learning, Growth, and Success!" 🎓🌍🚀
// "Study2ool – Unlock Your Potential!" 🚀
// "Study2ool – Your Future Starts Here!" 🌟
