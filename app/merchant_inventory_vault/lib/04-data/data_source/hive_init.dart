import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:merchant_inventory_vault/hive_registrar.g.dart';
import 'package:merchant_inventory_vault/04-data/data_source/hive_box.dart';

Future<void> initializeHive() async {
  await Hive.initFlutter();

  Hive.registerAdapters();

  await producBox();
}


// 