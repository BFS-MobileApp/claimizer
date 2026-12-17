import 'package:Cliamizer/res/app_ui.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../generated/l10n.dart';
import '../../../res/colors.dart';
import '../../../res/styles.dart';

class BuildDescriptionField extends StatelessWidget {
  const BuildDescriptionField({Key? key,required this.provider}) : super(key: key);
  final ClaimsProvider provider;
  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
      builder: (context, pr, child) =>  TextFormField(
        controller: pr.description,
        maxLines: 3,
        textInputAction: TextInputAction.done,
        // Theme-aware text (was dark navy, unreadable in dark mode).
        style: AppUi.fieldText(context),
        validator: (val){
          if(val!.isEmpty){
            return S.of(context)!.descriptionRequired;
          }
          return null;
        },
        decoration: InputDecoration(
          hintText: S.of(context)!.writeYourThoughtsHere,
          hintStyle: AppUi.fieldHint(context),
          filled: true,
          fillColor: AppUi.fieldFill(context),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppUi.border(context)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppUi.border(context)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppUi.border(context)),
          ),
        ),
      ),
    );
  }
}
