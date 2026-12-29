import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../CommonUtils/FullScreenImage.dart';
import '../../generated/l10n.dart';
import '../../res/app_ui.dart';
import '../image_loader.dart';
import 'app_widgets.dart';
import 'pdf_view_screen.dart';

/// Shared rules for every upload in the app.
class AttachmentRules {
  AttachmentRules._();

  static const int maxSizeMb = 5;
  static const int maxSizeBytes = maxSizeMb * 1024 * 1024;
  static const List<String> extensions = ['jpg', 'jpeg', 'png', 'pdf'];

  static String ext(String path) {
    final name = path.split(RegExp(r'[\\/]')).last;
    final dot = name.lastIndexOf('.');
    return dot == -1 ? '' : name.substring(dot + 1).toLowerCase();
  }

  static bool isPdf(String path) => ext(path) == 'pdf';

  static bool isImage(String path) => const ['jpg', 'jpeg', 'png', 'heic', 'webp'].contains(ext(path));

  static String fileName(String path) => path.split(RegExp(r'[\\/]')).last;
}

/// "Images & Documents" upload box + thumbnails.
///
/// Every pick (camera, gallery or file browser) is APPENDED to [files]; a
/// photo taken with the camera never replaces the previous one. Files larger
/// than 5 MB or with an unsupported type are rejected with a message.
class AttachmentPicker extends StatelessWidget {
  const AttachmentPicker({
    Key? key,
    required this.files,
    required this.onChanged,
    this.title,
    this.maxFiles,
    this.boxHeight = 120,
    this.showTitle = true,
  }) : super(key: key);

  final List<File> files;
  final ValueChanged<List<File>> onChanged;
  final String? title;
  final int? maxFiles;
  final double boxHeight;
  final bool showTitle;

  bool get _single => maxFiles == 1;

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.red.shade700,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(8),
    ));
  }

  void _add(BuildContext context, List<File> picked) {
    final accepted = <File>[];
    for (final f in picked) {
      if (!AttachmentRules.extensions.contains(AttachmentRules.ext(f.path))) {
        _showError(context, S.of(context).unsupportedFileType);
        continue;
      }
      if (f.existsSync() && f.lengthSync() > AttachmentRules.maxSizeBytes) {
        _showError(context, '${S.of(context).fileTooLarge}: ${AttachmentRules.fileName(f.path)}');
        continue;
      }
      accepted.add(f);
    }
    if (accepted.isEmpty) return;
    if (_single) {
      onChanged([accepted.last]);
      return;
    }
    var next = [...files, ...accepted];
    if (maxFiles != null && next.length > maxFiles!) {
      next = next.sublist(0, maxFiles!);
      _showError(context, S.of(context).only4ImagesAllowed);
    }
    onChanged(next);
  }

  Future<void> _openSourceSheet(BuildContext context) async {
    final source = await showModalBottomSheet<int>(
      context: context,
      useSafeArea: true,
      backgroundColor: AppUi.surface(context),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppUi.border(ctx), borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 12),
              Text(title ?? S.of(ctx).imagesAndDocuments,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppUi.valueText(ctx))),
              const SizedBox(height: 8),
              _sourceTile(ctx, Icons.photo_camera_rounded, S.of(ctx).takePhotoCamera, 0),
              _sourceTile(ctx, Icons.photo_library_rounded, S.of(ctx).pickImage, 1),
              _sourceTile(ctx, Icons.insert_drive_file_rounded, S.of(ctx).chooseFile, 2),
            ],
          ),
        ),
      ),
    );
    if (source == null || !context.mounted) return;

    try {
      switch (source) {
        case 0:
          final shot = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 85, maxWidth: 2048);
          if (shot != null && context.mounted) _add(context, [File(shot.path)]);
          break;
        case 1:
          final List<XFile> images;
          if (_single) {
            final one = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85, maxWidth: 2048);
            images = one == null ? [] : [one];
          } else {
            images = await ImagePicker().pickMultiImage(imageQuality: 85, maxWidth: 2048);
          }
          if (context.mounted) _add(context, images.map((x) => File(x.path)).toList());
          break;
        case 2:
          final result = await FilePicker.platform.pickFiles(
            allowMultiple: !_single,
            type: FileType.custom,
            allowedExtensions: AttachmentRules.extensions,
          );
          if (result != null && context.mounted) {
            _add(context, result.files.where((f) => f.path != null).map((f) => File(f.path!)).toList());
          }
          break;
      }
    } catch (e) {
      if (context.mounted) _showError(context, S.of(context).anErrorOccurredTryAgainLater);
    }
  }

  Widget _sourceTile(BuildContext ctx, IconData icon, String label, int value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: AppUi.iconTint(ctx), shape: BoxShape.circle),
        child: Icon(icon, color: AppUi.brandRed, size: 22),
      ),
      title: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppUi.valueText(ctx))),
      trailing: Icon(Icons.chevron_right_rounded, color: AppUi.labelText(ctx)),
      onTap: () => Navigator.of(ctx).pop(value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final compact = boxHeight < 100;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTitle) ...[
          SectionTitle(title ?? S.of(context).imagesAndDocuments),
          const SizedBox(height: 8),
        ],
        InkWell(
          borderRadius: BorderRadius.circular(AppUi.fieldRadius),
          onTap: () => _openSourceSheet(context),
          child: Container(
            // Minimum height only: the box grows if the text needs more room.
            constraints: BoxConstraints(minHeight: boxHeight),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppUi.fieldFill(context),
              borderRadius: BorderRadius.circular(AppUi.fieldRadius),
              border: Border.all(color: AppUi.border(context), width: 1.2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: compact ? 32 : 44,
                  height: compact ? 32 : 44,
                  decoration: BoxDecoration(color: AppUi.iconTint(context), shape: BoxShape.circle),
                  child: Icon(Icons.upload_rounded, color: AppUi.titleRed(context), size: compact ? 18 : 24),
                ),
                SizedBox(height: compact ? 4 : 8),
                Text(S.of(context).tapToUpload,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppUi.titleRed(context))),
                const SizedBox(height: 2),
                Text(S.of(context).uploadFormatsHint,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: AppUi.subText(context))),
              ],
            ),
          ),
        ),
        if (files.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (var i = 0; i < files.length; i++)
                _LocalThumb(
                  file: files[i],
                  onRemove: () => onChanged([...files]..removeAt(i)),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LocalThumb extends StatelessWidget {
  const _LocalThumb({required this.file, required this.onRemove});

  final File file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    const size = 64.0;
    return SizedBox(
      width: size + 8,
      height: size + 8,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AttachmentRules.isPdf(file.path)
                  ? GestureDetector(
                      onTap: () => PdfViewScreen.open(context,
                          source: file.path, title: AttachmentRules.fileName(file.path)),
                      child: PdfTile(name: AttachmentRules.fileName(file.path), size: size),
                    )
                  : Image.file(file, width: size, height: size, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(color: Color(0xFFE53935), shape: BoxShape.circle),
                child: const Icon(Icons.close_rounded, color: Colors.white, size: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Square tile that makes a PDF attachment obvious.
class PdfTile extends StatelessWidget {
  const PdfTile({Key? key, required this.name, this.size = 64}) : super(key: key);

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      color: AppUi.isDark(context) ? const Color(0xFF2E2E2E) : const Color(0xFFF1F1F1),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.picture_as_pdf_rounded, color: Color(0xFFE53935), size: 28),
          const SizedBox(height: 2),
          Text(name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 9, color: AppUi.subText(context))),
        ],
      ),
    );
  }
}

/// Horizontal strip of already-uploaded (remote) files. Images open full
/// screen, PDFs open in the in-app viewer.
class RemoteFilesStrip extends StatelessWidget {
  const RemoteFilesStrip({Key? key, required this.urls, this.size = 64}) : super(key: key);

  final List<String> urls;
  final double size;

  @override
  Widget build(BuildContext context) {
    final valid = urls.where((u) => u.trim().isNotEmpty && u != 'null').toList();
    if (valid.isEmpty) {
      return Text(S.of(context).noFiles, style: TextStyle(fontSize: 13, color: AppUi.labelText(context)));
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: valid.map((url) {
        final pdf = AttachmentRules.isPdf(url.split('?').first);
        return GestureDetector(
          onTap: () {
            if (pdf) {
              PdfViewScreen.open(context,
                  source: url, title: AttachmentRules.fileName(url.split('?').first));
            } else {
              Navigator.push(context, MaterialPageRoute(builder: (_) => FullScreenImage(image: url)));
            }
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: pdf
                ? PdfTile(name: AttachmentRules.fileName(url.split('?').first), size: size)
                : ImageLoader(imageUrl: url, width: size, height: size, fit: BoxFit.cover),
          ),
        );
      }).toList(),
    );
  }
}
