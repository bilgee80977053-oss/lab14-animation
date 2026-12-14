import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

// GitHub Actions sets this to the actual repository URL during deployment.
const repositoryUrl = String.fromEnvironment('GITHUB_REPO_URL',
    defaultValue: 'https://github.com/bilgee80977053-oss/lab14-animation');
const sourceBranch = String.fromEnvironment('GITHUB_BRANCH', defaultValue: 'main');

Uri sourceUri([String? file]) => Uri.parse(file == null
    ? repositoryUrl
    : '$repositoryUrl/blob/$sourceBranch/lib/$file');

Future<void> openSource(BuildContext context, [String? file]) async {
  final uri = sourceUri(file);
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication, webOnlyWindowName: '_blank')) return;
  } catch (_) {
    // If the browser cannot open the URL, let the user copy it instead.
  }
  if (!context.mounted) return;
  await showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
    title: const Text('GitHub холбоос'),
    content: SelectableText(uri.toString()),
    actions: [TextButton(onPressed: () async {
      await Clipboard.setData(ClipboardData(text: uri.toString()));
      if (dialogContext.mounted) Navigator.pop(dialogContext);
    }, child: const Text('Хуулах'))],
  ));
}

class SourceButton extends StatelessWidget {
  const SourceButton({super.key, this.file});
  final String? file;
  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: file == null ? 'GitHub — эх код' : 'Дасгалын эх код',
    onPressed: () => openSource(context, file),
    icon: const Icon(Icons.code_rounded),
  );
}
