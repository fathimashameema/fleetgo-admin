import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';

final passwordVisibilityProvider = StateProvider<Map<String, bool>>(
  (ref) => {},
);
final scaffoldKeyProvider = Provider<GlobalKey<ScaffoldState>>((ref) {
  return GlobalKey<ScaffoldState>();
});
