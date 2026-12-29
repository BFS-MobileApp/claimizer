import 'package:Cliamizer/CommonUtils/image_utils.dart';
import 'package:Cliamizer/app_widgets/claimizer_app_bar.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/generated/l10n.dart';
import 'package:Cliamizer/network/models/emergency_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

/// Emergency numbers of the company; tapping one opens the dialer.
class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key, required this.companies});

  final List<Company> companies;

  Future<void> _call(String phone) => launchUrl(Uri(scheme: 'tel', path: phone));

  @override
  Widget build(BuildContext context) {
    final contacts = companies.isEmpty ? const <EmergencyContact>[] : companies.first.emergencyContacts;
    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, 8, AppUi.pagePadding, 8),
              child: ClaimizerAppBar(title: S.of(context).emergencyContacts),
            ),
            Expanded(
              child: contacts.isEmpty
                  ? Center(
                      child: Text(S.of(context).noDataAvailable,
                          style: TextStyle(fontSize: 15, color: AppUi.subText(context))),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppUi.pagePadding),
                      itemCount: contacts.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppUi.gap),
                      itemBuilder: (context, i) => _contactCard(context, contacts[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactCard(BuildContext context, EmergencyContact contact) {
    return Material(
      color: AppUi.surface(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        side: const BorderSide(color: AppUi.brandRed),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _call(contact.number),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(contact.title,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppUi.valueText(context))),
              const SizedBox(height: 10),
              Row(
                children: [
                  SvgPicture.asset(ImageUtils.getSVGPath('emergencyCall'), width: 20, height: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(AppUi.ltr(contact.number),
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppUi.valueText(context))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
