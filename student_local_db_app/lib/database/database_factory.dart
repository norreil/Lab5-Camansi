import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

DatabaseFactory get databaseFactoryImpl {
  if (kIsWeb) {
    throw UnsupportedError('Database operations are not supported on the web in this implementation.');
  } else {
    return databaseFactory;
  }
}