import 'dart:typed_data';
import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:flutter/material.dart';

class PdfViewerWidget extends StatefulWidget {
  final Uint8List pdfBytes;

  const PdfViewerWidget({super.key, required this.pdfBytes});

  @override
  State<PdfViewerWidget> createState() => _PdfViewerWidgetState();
}

class _PdfViewerWidgetState extends State<PdfViewerWidget> {
  late final String _viewType;
  late final String _pdfUrl;

  @override
  void initState() {
    super.initState();

    _viewType = 'pdf_iframe_${DateTime.now().millisecondsSinceEpoch}';

    final blob = html.Blob([widget.pdfBytes], 'application/pdf');

    _pdfUrl = html.Url.createObjectUrlFromBlob(blob);

    final iframe = html.IFrameElement()
      ..src = _pdfUrl
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..allowFullscreen = true;

    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => iframe,
    );
  }

  @override
  void dispose() {
    html.Url.revokeObjectUrl(_pdfUrl);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Hello"),
        Container(child: SizedBox(height: 50)),
        Expanded(
          child: Stack(
            children: [
              HtmlElementView(viewType: _viewType),

              // Transparent overlay
              Positioned.fill(child: Container(color: Colors.transparent)),
            ],
          ),
        ),
      ],
    );
  }
}
