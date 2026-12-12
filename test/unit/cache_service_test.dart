import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:openfxpedia/core/config.dart';
import 'package:openfxpedia/services/cache_service.dart';

void main() {
  late Directory supportDirectory;
  late CacheService cache;

  setUp(() async {
    supportDirectory = await Directory.systemTemp.createTemp(
      'openfxpedia-cache-test-',
    );
    cache = CacheService(supportDirectory: supportDirectory);
    await cache.init();
  });

  tearDown(() async {
    await cache.close();
    await Hive.close();
    await supportDirectory.delete(recursive: true);
  });

  test('malformed rate snapshots are discarded as cache misses', () async {
    await Hive.box<String>(
      AppConfig.encryptedRatesBoxName,
    ).put('usd', '{"rates":{"eur":"invalid"},"timestamp":"not-a-date"}');

    final snapshot = cache.getCachedRateSnapshot('usd');

    expect(snapshot.rates, isNull);
    expect(snapshot.timestamp, isNull);
    expect(snapshot.isStale, isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(
      Hive.box<String>(AppConfig.encryptedRatesBoxName).containsKey('usd'),
      isFalse,
    );
  });

  test(
    'malformed catalog and favorites do not throw during startup reads',
    () async {
      await Hive.box<String>(
        AppConfig.encryptedCurrenciesBoxName,
      ).put('catalog', jsonEncode({'catalog': [], 'timestamp': 'not-a-date'}));
      await Hive.box<String>(
        AppConfig.encryptedPrefsBoxName,
      ).put(AppConfig.favoritesKey, '[1, "usd"]');

      final catalog = cache.getCachedCatalog();
      final favorites = cache.getFavorites();

      expect(catalog.catalog, isNull);
      expect(catalog.isStale, isTrue);
      expect(favorites, isEmpty);
      await Future<void>.delayed(Duration.zero);
      expect(
        Hive.box<String>(
          AppConfig.encryptedCurrenciesBoxName,
        ).containsKey('catalog'),
        isFalse,
      );
      expect(
        Hive.box<String>(
          AppConfig.encryptedPrefsBoxName,
        ).containsKey(AppConfig.favoritesKey),
        isFalse,
      );
    },
  );

  test('valid cache values still round-trip', () async {
    final timestamp = DateTime.utc(2026, 12, 12);
    await cache.putRateSnapshot(
      'usd',
      const {'eur': 0.9},
      timestamp,
      source: 'frankfurter',
    );
    await cache.putCurrencyCatalog(const {'usd': 'US Dollar'}, timestamp);
    await cache.putFavorites(const ['usd']);

    expect(cache.getCachedRateSnapshot('usd').rates, {'eur': 0.9});
    expect(cache.getCachedCatalog().catalog, {'usd': 'US Dollar'});
    expect(cache.getFavorites(), ['usd']);
  });
}
