import 'package:Cliamizer/CommonUtils/status_colors.dart';
import 'package:Cliamizer/app_widgets/claimizer_app_bar.dart';
import 'package:Cliamizer/res/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../../app_widgets/image_loader.dart';
import '../../../generated/l10n.dart';
import '../../../helper.dart';
import '../../../network/models/ClaimDetailsResponse.dart';
import '../../../res/assets_manager.dart';

/// Claim history: Timeline (status milestones), Working Hours and Staff.
/// All colors come from [AppUi] so the screen works in light and dark mode.
class TechnicianHistory extends StatefulWidget {
  final List<Employee> employeeList;
  final List<Logs> logList;
  final List<Time> timeList;

  const TechnicianHistory({super.key, required this.employeeList, required this.logList, required this.timeList});

  @override
  State<TechnicianHistory> createState() => _TechnicianHistoryState();
}

class _TechnicianHistoryState extends State<TechnicianHistory> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClaimizerAppBar(title: S.of(context).History),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppUi.pagePadding, vertical: 4),
              child: _SegmentedTabs(
                labels: [S.of(context).timeline, S.of(context).workingHours, S.of(context).staff],
                selected: _tabController.index,
                onSelected: (i) => _tabController.animateTo(i),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildTimeline(), _buildWorkingHours(), _buildStaffGrid()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Timeline ──────────────────────────────────────────────────────────────

  Widget _buildTimeline() {
    if (widget.logList.isEmpty) return const _EmptyState();
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, AppUi.gap, AppUi.pagePadding, 24),
      itemCount: widget.logList.length,
      itemBuilder: (context, i) {
        final log = widget.logList[i];
        return _MilestoneTile(
          status: log.name,
          date: _fmt(log.createdAt, 'yyyy-MM-dd'),
          time: _fmt(log.createdAt, 'h:mm a'),
          user: log.createdBy.name,
          reason: log.reason?.toString(),
          color: StatusColors.of(context, log.name),
          icon: Helper.getLogImage(log.name),
          isFirst: i == 0,
          isLast: i == widget.logList.length - 1,
        );
      },
    );
  }

  static String _fmt(String raw, String pattern) {
    try {
      return DateFormat(pattern, 'en').format(DateTime.parse(raw));
    } catch (_) {
      return raw;
    }
  }

  // ── Working hours ─────────────────────────────────────────────────────────

  Widget _buildWorkingHours() {
    if (widget.timeList.isEmpty) return const _EmptyState();
    final header = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppUi.titleRed(context));
    return Container(
      margin: const EdgeInsets.fromLTRB(AppUi.pagePadding, AppUi.gap, AppUi.pagePadding, AppUi.pagePadding),
      decoration: BoxDecoration(
        color: AppUi.surface(context),
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        border: Border.all(color: AppUi.border(context)),
        boxShadow: AppUi.cardShadow(context),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                const SizedBox(width: 36),
                Expanded(child: Text(S.of(context).startOn, style: header)),
                Expanded(child: Text(S.of(context).endOn, style: header)),
                Expanded(child: Text(S.of(context).duration, style: header)),
              ],
            ),
          ),
          Divider(height: 1, color: AppUi.divider(context)),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: widget.timeList.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: AppUi.divider(context)),
              itemBuilder: (ctx, pos) {
                final t = widget.timeList[pos];
                return _hoursRow(
                  t.createdBy.avatar,
                  Helper.extractDate(t.startOn),
                  Helper.extractTime(t.startOn),
                  Helper.extractDate(t.endOn),
                  Helper.extractTime(t.endOn),
                  Helper.calculateDuration(t.startOn, t.endOn),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _hoursRow(String avatar, String sDate, String sTime, String eDate, String eTime, String duration) {
    final value = TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppUi.valueText(context));
    final sub = TextStyle(fontSize: 12, color: AppUi.subText(context));
    Widget cell(String a, String b) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text(AppUi.ltr(a), style: value), Text(AppUi.ltr(b), style: sub)],
          ),
        );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          ClipOval(child: ImageLoader(imageUrl: avatar, width: 28, height: 28)),
          const SizedBox(width: 8),
          cell(sDate, sTime),
          cell(eDate, eTime),
          Expanded(child: Text(AppUi.ltr(duration), style: value)),
        ],
      ),
    );
  }

  // ── Staff ─────────────────────────────────────────────────────────────────

  Widget _buildStaffGrid() {
    if (widget.employeeList.isEmpty) return const _EmptyState();
    return GridView.builder(
      padding: const EdgeInsets.all(AppUi.pagePadding),
      itemCount: widget.employeeList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final e = widget.employeeList[index];
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: AppUi.surface(context),
            borderRadius: BorderRadius.circular(AppUi.cardRadius),
            border: Border.all(color: AppUi.border(context)),
            boxShadow: AppUi.cardShadow(context),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipOval(child: ImageLoader(imageUrl: e.imageUrl, width: 52, height: 52)),
              const SizedBox(height: 8),
              Text(
                e.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppUi.valueText(context)),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// One milestone: colored icon node on a vertical rail + a card with the
/// status, date/time, who did it and (if any) the reason.
class _MilestoneTile extends StatelessWidget {
  const _MilestoneTile({
    required this.status,
    required this.date,
    required this.time,
    required this.user,
    required this.reason,
    required this.color,
    required this.icon,
    required this.isFirst,
    required this.isLast,
  });

  final String status, date, time, user, icon;
  final String? reason;
  final Color color;
  final bool isFirst, isLast;

  static const double _node = 40;

  @override
  Widget build(BuildContext context) {
    final rail = AppUi.border(context);
    final hasReason = reason != null && reason!.trim().isNotEmpty && reason != 'null';
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Rail + node
          SizedBox(
            width: _node,
            child: Column(
              children: [
                Container(width: 2, height: 14, color: isFirst ? Colors.transparent : rail),
                Container(
                  width: _node,
                  height: _node,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(AppUi.isDark(context) ? 0.22 : 0.14),
                    border: Border.all(color: color, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: icon.isEmpty
                      ? Icon(Icons.flag_rounded, size: 18, color: color)
                      : SvgPicture.asset(icon, width: 20, height: 20),
                ),
                Expanded(child: Container(width: 2, color: isLast ? Colors.transparent : rail)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppUi.gap),
              // Uniform border (rounded corners need one border color); the
              // status color is a stripe drawn inside the clipped card.
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppUi.surface(context),
                  borderRadius: BorderRadius.circular(AppUi.cardRadius),
                  border: Border.all(color: AppUi.border(context)),
                  boxShadow: AppUi.cardShadow(context),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(width: 4, color: color),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    status,
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: color),
                                  ),
                                ),
                                Icon(Icons.schedule_rounded, size: 14, color: AppUi.subText(context)),
                                const SizedBox(width: 4),
                                Text(AppUi.ltr(time), style: TextStyle(fontSize: 12, color: AppUi.subText(context))),
                              ],
                            ),
                            const SizedBox(height: 6),
                            _line(context, Icons.calendar_today_rounded, AppUi.ltr(date)),
                            const SizedBox(height: 4),
                            _line(context, Icons.person_outline_rounded, user),
                            if (hasReason) ...[
                              const SizedBox(height: 4),
                              _line(context, Icons.notes_rounded, reason!),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _line(BuildContext context, IconData icon, String text) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 14, color: AppUi.labelText(context)),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, color: AppUi.valueText(context))),
          ),
        ],
      );
}

/// Pill-style segmented tabs, theme-aware.
class _SegmentedTabs extends StatelessWidget {
  const _SegmentedTabs({required this.labels, required this.selected, required this.onSelected});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  // Three separate pills with the same fixed gap between them, so the
  // spacing looks equal whichever tab is selected (client note). Long
  // labels shrink to fit instead of touching the next pill.
  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: _gap),
            Expanded(child: _pill(context, i)),
          ],
        ],
      ),
    );
  }

  Widget _pill(BuildContext context, int i) {
    final isSelected = i == selected;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onSelected(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppUi.brandRed : AppUi.fieldFill(context),
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: isSelected ? AppUi.brandRed : AppUi.border(context)),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            labels[i],
            maxLines: 1,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppUi.subText(context),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AssetsManager.noDataImage, width: 80, height: 80),
          const SizedBox(height: 8),
          Text(
            S.of(context).noDataAvailable,
            style: TextStyle(fontSize: 16, color: AppUi.subText(context), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
