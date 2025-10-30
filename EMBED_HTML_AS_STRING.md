# How to Embed HTML as String in Dart

## Current Approach
You're currently loading from: `web/test_tiptap.html`

## Better Approach: Embed HTML as String

Instead of maintaining a separate HTML file, you can store it as a string in Dart and load it dynamically.

### Step 1: Create a Script to Extract HTML Content

```bash
# Run this to create the string file
node -e "const fs=require('fs');const html=fs.readFileSync('web/test_tiptap.html','utf8');const dart=`class TiptapHtmlContent { static const String html = r'''\${html.replace(/'/g, \"\\\\'\")}'''; }\`;fs.writeFileSync('lib/custom_code/widgets/tiptap_html_string.dart', dart);"
```

### Step 2: Update quill_editor.dart

Replace the iframe src with a Blob URL:

```dart
import 'dart:convert';
import 'dart:html' as html;
import 'tiptap_html_string.dart';

void _registerViewFactory() {
  ui.platformViewRegistry.registerViewFactory('inline-html-$_viewId',
      (int viewId) {
    // Create Blob from HTML string
    final htmlBlob = html.Blob(
      [utf8.encode(TiptapHtmlContent.html)], 
      'text/html'
    );
    final url = html.Url.createObjectUrlFromBlob(htmlBlob);
    
    _iframe = html.IFrameElement()
      ..src = url
      ..style.border = '0'
      ..style.width = '100%'
      ..style.height = '100%';
      
    // ... rest of your code
  });
}
```

### Benefits
✅ No external HTML file needed
✅ Everything in Dart
✅ Easy to package
✅ Single file to manage

### OR Keep Current Setup (Recommended)

Your current setup with `/test_tiptap.html` actually works perfectly for packaging! 

**The web/ folder is included in the package**, so when you create a package and someone adds it to their project, the HTML file will be automatically available.

Just keep your current code - it's already package-ready! 🎉



