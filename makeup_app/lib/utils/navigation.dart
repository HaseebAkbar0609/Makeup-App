import 'package:flutter/material.dart';

/// Global navigator key so non-widget code (e.g. notification tap handlers,
/// background services) can drive navigation. Wired into [MaterialApp].
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
