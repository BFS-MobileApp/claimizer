import 'package:Cliamizer/app_widgets/image_loader.dart';
import 'package:Cliamizer/app_widgets/ui_kit/app_back_button.dart';
import 'package:Cliamizer/res/app_ui.dart';
import 'package:flutter/material.dart';

class FullScreenImage extends StatelessWidget {
  final String image;

  const FullScreenImage({Key? key, required this.image}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(AppUi.pagePadding, 8, AppUi.pagePadding, 8),
              child: Align(alignment: AlignmentDirectional.centerStart, child: AppBackButton()),
            ),
            Expanded(
              child: ImageLoader(imageUrl: image),
            ),
          ],
        ),
      ),
    );
  }
}
