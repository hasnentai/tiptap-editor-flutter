#!/bin/bash

# Script to create a Flutter package from the Tiptap Editor

echo "Creating Flutter Tiptap Editor Package..."

PACKAGE_NAME="tiptap_editor_flutter"
PACKAGE_DIR="../$PACKAGE_NAME"

# Create package directory
mkdir -p "$PACKAGE_DIR/lib/src/widgets"
mkdir -p "$PACKAGE_DIR/web/assets"

echo "📁 Created package directory structure"

# Copy widget files
cp lib/custom_code/widgets/quill_editor.dart "$PACKAGE_DIR/lib/src/widgets/"
cp lib/custom_code/widgets/quill_toolbar.dart "$PACKAGE_DIR/lib/src/widgets/"
cp lib/custom_code/widgets/index.dart "$PACKAGE_DIR/lib/src/widgets/"

echo "📦 Copied widget files"

# Copy HTML file
cp web/test_tiptap.html "$PACKAGE_DIR/web/assets/editor.html"

echo "🌐 Copied HTML editor file"

# Create main export file
cat > "$PACKAGE_DIR/lib/tiptap_editor.dart" << 'EOF'
library tiptap_editor;

// Export all public widgets
export 'src/widgets/quill_editor.dart';
export 'src/widgets/quill_toolbar.dart';
EOF

echo "📝 Created main export file"

# Create pubspec.yaml
cat > "$PACKAGE_DIR/pubspec.yaml" << 'EOF'
name: tiptap_editor_flutter
description: A powerful rich text editor with table support built with Tiptap.js for Flutter Web
version: 1.0.0
homepage: https://github.com/yourusername/tiptap_editor_flutter
repository: https://github.com/yourusername/tiptap_editor_flutter

environment:
  sdk: '>=3.0.0 <4.0.0'
  flutter: '>=3.0.0'

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0

flutter:
  assets:
    - web/assets/editor.html
EOF

echo "⚙️  Created pubspec.yaml"

# Update quill_editor.dart to use the new path
sed -i.bak 's|/test_tiptap.html|/assets/editor.html|g' "$PACKAGE_DIR/lib/src/widgets/quill_editor.dart"
rm "$PACKAGE_DIR/lib/src/widgets/quill_editor.dart.bak" 2>/dev/null

echo "🔧 Updated file paths"

# Create README
cat > "$PACKAGE_DIR/README.md" << 'EOF'
# Tiptap Editor Flutter

A powerful rich text editor with table support for Flutter Web applications.

## Features

- ✅ Full rich text editing with Tiptap.js
- ✅ Table support with merge/split capabilities
- ✅ Cell background colors
- ✅ Right-click context menu
- ✅ Customizable toolbar
- ✅ Viewport-aware menus

## Installation

```yaml
dependencies:
  tiptap_editor_flutter:
    path: ../tiptap_editor_flutter
```

## Usage

```dart
import 'package:tiptap_editor_flutter/tiptap_editor.dart';

QuillEditor(
  width: 848,
  height: 320,
  onMessageReceived: (content) {
    print('Editor content: $content');
  },
)
```

## Example

```dart
Column(
  children: [
    QuillToolbar(onAction: handleAction),
    QuillEditor(
      onMessageReceived: handleContentChange,
    ),
  ],
)
```
EOF

echo "📖 Created README.md"

# Create CHANGELOG
cat > "$PACKAGE_DIR/CHANGELOG.md" << 'EOF'
# Changelog

## 1.0.0

- Initial release
- Rich text editing with Tiptap.js
- Table support with merge/split
- Cell background colors
- Right-click context menu
- Customizable toolbar
EOF

echo "📜 Created CHANGELOG.md"

echo ""
echo "✅ Package created successfully in: $PACKAGE_DIR"
echo ""
echo "📋 Next steps:"
echo "1. cd $PACKAGE_DIR"
echo "2. Update the asset path in quill_editor.dart if needed"
echo "3. Test the package: flutter pub get"
echo "4. Create a test app to verify it works"
echo ""
echo "📦 To use in your project:"
echo "  dependencies:"
echo "    tiptap_editor_flutter:"
echo "      path: $PACKAGE_DIR"



