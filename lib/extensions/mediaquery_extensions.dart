import 'package:flutter/material.dart';

extension MediaqueryExtensions on BuildContext {
  Size get mediaQuery => MediaQuery.of(this).size;
}
