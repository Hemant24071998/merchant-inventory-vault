import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:flutter/widgets.dart';

Future<void> initializeHive() async {
  await Hive.initFlutter();
}


// adapter registration is way to 
