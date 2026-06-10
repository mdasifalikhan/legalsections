import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

class LegalCodeViewer extends StatefulWidget {
  final String content;
  final String title;

  const LegalCodeViewer({
    super.key,
    required this.content,
    required this.title,
  });

  @override
  State<LegalCodeViewer> createState() => _LegalCodeViewerState();
}

class _LegalCodeViewerState extends State<LegalCodeViewer> {
  bool _copied = false;

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: widget.content));
    setState(() {
      _copied = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.title} copied to clipboard.'),
        backgroundColor: AppColors.correctGreen,
        duration: const Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copied = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerBg = isDark ? AppColors.deepSlate : AppColors.softClay;
    final bodyBg = isDark ? Colors.black.withOpacity(0.3) : Colors.white.withOpacity(0.6);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: bodyBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.deepSlate : AppColors.softClay,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: headerBg,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(11),
                topRight: Radius.circular(11),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _copied ? Icons.check_circle : Icons.copy,
                    size: 16,
                    color: _copied 
                        ? AppColors.correctGreen 
                        : (isDark ? Colors.white70 : AppColors.charcoalText),
                  ),
                  onPressed: _copyToClipboard,
                  tooltip: 'Copy Template',
                  constraints: const BoxConstraints(),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          
          // Code/Draft Body
          Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText.rich(
                _highlightContent(widget.content, isDark),
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  height: 1.5,
                  color: isDark ? Colors.white70 : AppColors.charcoalText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  TextSpan _highlightContent(String text, bool isDark) {
    final List<TextSpan> spans = [];
    final lines = text.split('\n');

    final keywordColor = isDark ? AppColors.brassAccent : AppColors.primaryBronze;
    final commentColor = isDark ? Colors.white38 : Colors.black38;
    final placeholderColor = isDark ? const Color(0xFFE74C3C) : const Color(0xFFC0392B);

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];

      // Highlight comments or headers
      if (line.startsWith('//') || line.startsWith('/*') || line.startsWith('*')) {
        spans.add(TextSpan(text: line, style: TextStyle(color: commentColor)));
      } else {
        // Parse line word by word or detect placeholders like [BracketedText]
        final wordsSpans = _parseLine(line, keywordColor, placeholderColor);
        spans.addAll(wordsSpans);
      }

      if (i < lines.length - 1) {
        spans.add(const TextSpan(text: '\n'));
      }
    }

    return TextSpan(children: spans);
  }

  List<TextSpan> _parseLine(String line, Color keywordColor, Color placeholderColor) {
    final List<TextSpan> spans = [];
    
    // Regular expression to identify placeholders like [Something]
    final regex = RegExp(r'\[[^\]]+\]');
    final matches = regex.allMatches(line);

    if (matches.isEmpty) {
      // No placeholders, highlight keywords
      spans.add(_highlightKeywords(line, keywordColor));
    } else {
      int lastIndex = 0;
      for (final match in matches) {
        if (match.start > lastIndex) {
          spans.add(_highlightKeywords(
            line.substring(lastIndex, match.start),
            keywordColor,
          ));
        }
        spans.add(TextSpan(
          text: line.substring(match.start, match.end),
          style: TextStyle(
            color: placeholderColor,
            fontWeight: FontWeight.bold,
          ),
        ));
        lastIndex = match.end;
      }
      if (lastIndex < line.length) {
        spans.add(_highlightKeywords(
          line.substring(lastIndex),
          keywordColor,
        ));
      }
    }
    return spans;
  }

  TextSpan _highlightKeywords(String text, Color keywordColor) {
    // List of legal keywords or structural draft headers
    final keywords = [
      'SUBJECT', 'SUBJECT:', 'TO:', 'To,', 'Versus', 'IN THE MATTER OF', 
      'PETITION', 'WRIT', 'HABEAS CORPUS', 'MANDAMUS', 'CERTIORARI', 
      'COURT', 'STATE', 'COMPLAINT', 'FIR', 'UNDER SECTION', 'BNS', 'IPC', 
      'CrPC', 'BNSS', 'BSA', 'IEA', 'bool', 'void', 'required', 'return', 
      'if', 'else', 'true', 'false', 'analyzeHomicideLiability', 'class', 'extends'
    ];

    final List<TextSpan> wordSpans = [];
    
    // Simple word splitting matching keywords
    // To preserve spaces correctly, split by boundary or run a quick scan
    final regex = RegExp(r'(\w+)|(\W+)');
    final matches = regex.allMatches(text);

    for (final match in matches) {
      final part = match.group(0) ?? '';
      if (keywords.contains(part)) {
        wordSpans.add(TextSpan(
          text: part,
          style: TextStyle(
            color: keywordColor,
            fontWeight: FontWeight.bold,
          ),
        ));
      } else {
        wordSpans.add(TextSpan(text: part));
      }
    }

    return TextSpan(children: wordSpans);
  }
}
