import 'package:flutter/material.dart';

import 'ui_kit/app_widgets.dart';

/// Section header with padding; same look as [SectionTitle] everywhere.
class AppHeadline extends StatelessWidget {
  const AppHeadline({Key? key, required this.title, this.padding = EdgeInsets.zero}) : super(key: key);

  final String title;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(padding: padding, child: SectionTitle(title));
}
