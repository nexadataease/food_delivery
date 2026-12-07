import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ResponsiveNum on num {
  double get resW => kIsWeb ? toDouble() : w;

  double get resH => kIsWeb ? toDouble() : h;

  double get resSp => kIsWeb ? toDouble() : sp;

  double get resR => kIsWeb ? toDouble() : r;
}
