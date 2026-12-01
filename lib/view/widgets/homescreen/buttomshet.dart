import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _maxCvBytes = 5 * 1024 * 1024;



class CvUploadSheet extends StatefulWidget {
  const CvUploadSheet();

  @override
  State<CvUploadSheet> createState() => _CvUploadSheetState();
}

class _CvUploadSheetState extends State<CvUploadSheet> {
  bool _picking = false;

  Future<void> _pickCv() async {
    setState(() => _picking = true);

    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
    );

    if (!mounted) return;
    setState(() => _picking = false);

    // المستخدم لغى الاختيار
    if (result.isEmpty) return;

    final file = result[0];

    if (file.path == null) {
      _showError('Could not read the file'.tr);
      return;
    }

    // if (file.size > _maxCvBytes) {
    //   _showError('Please choose a PDF smaller than 5 MB'.tr);
    //   return;
    // }

    Navigator.of(context).pop(file);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.upload_file_rounded,
              size: 48,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Upload your CV'.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              'PDF only, up to 5 MB'.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _picking ? null : _pickCv,
              icon: _picking
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.picture_as_pdf_rounded),
              label: Text('Choose PDF from phone'.tr),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
