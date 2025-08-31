// Generated file - do not edit manually
// Generated on: {{generated_date}}
// Source: {{{figma_document_url}}}

import 'package:flutter/widgets.dart';

const _package = 'package';

class {{class_name.pascalCase()}} {
  const {{class_name.pascalCase()}}();
{{#icons}}

  Widget {{name.camelCase()}}({double? width, double? height}) => SvgImage.asset(
    '{{{path}}}',
    package: _package,
    width: width,
    height: height,
  );
{{/icons}}
}
