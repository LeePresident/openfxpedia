import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:openfxpedia/core/config.dart';
import 'package:openfxpedia/providers/app_state.dart';
import 'package:openfxpedia/services/cache_service.dart';
import 'package:openfxpedia/services/conversion_service.dart';
import 'package:openfxpedia/services/currency_catalog.dart';
import 'package:openfxpedia/services/exchange_client.dart';
import 'package:openfxpedia/services/exchange_api_source.dart';
import 'package:openfxpedia/services/exchange_provider.dart';
import 'package:openfxpedia/services/favorites_service.dart';
import 'package:openfxpedia/services/update_service.dart';

const _assetName = 'openfxpedia_1.0.9.apk';
const _assetUrl =
    'https://github.com/LeePresident/openfxpedia/releases/download/v1.0.9/$_assetName';

class _CatalogClient extends ExchangeClient {
  int catalogRequests = 0;

  @override
  Future<Map<String, String>> fetchCurrencyCatalog() async {
    catalogRequests++;
    return {'usd': 'US Dollar', 'eur': 'Euro'};
  }
}

class _OfflineExchangeClient extends ExchangeClient {
  int latestRateRequests = 0;

  @override
  Future<ExchangeRateSnapshot> fetchRateSnapshotFor(
    String base, {
    String? target,
    ExchangeApiSource preferredSource = ExchangeApiSource.auto,
  }) async {
    latestRateRequests++;
    throw const SocketException('Network is unreachable');
  }
}

class _UpdateFlowClient extends http.BaseClient {
  _UpdateFlowClient(this.releaseBody, this.assetBody);

  final String releaseBody;
  final List<int> assetBody;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (request.url.path.endsWith('/releases')) {
      return http.StreamedResponse(Stream.value(utf8.encode(releaseBody)), 200);
    }
    if (request.url.toString() == _assetUrl) {
      return http.StreamedResponse(
        Stream.fromIterable([
          assetBody.sublist(0, assetBody.length ~/ 2),
          assetBody.sublist(assetBody.length ~/ 2),
        ]),
        200,
      );
    }
    throw StateError('Unexpected update URL: ${request.url}');
  }
}

Future<CacheService> _createCache() async {
  final supportDirectory = await Directory.systemTemp.createTemp(
    'openfxpedia-integration-cache-',
  );
  final cache = CacheService(supportDirectory: supportDirectory);
  await cache.init();
  addTearDown(() async {
    await cache.close();
    await Hive.close();
    await supportDirectory.delete(recursive: true);
  });
  return cache;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('app startup refreshes a malformed cached currency catalog', () async {
    final cache = await _createCache();
    await Hive.box<String>(
      AppConfig.encryptedCurrenciesBoxName,
    ).put('catalog', '{"catalog":[],"timestamp":"broken"}');

    final client = _CatalogClient();
    final state = AppState(
      conversionService: ConversionService(client: client, cache: cache),
      catalogService: CurrencyCatalogService(client: client, cache: cache),
      favoritesService: FavoritesService(cache: cache),
      cacheService: cache,
      systemLocales: () => [const Locale('en')],
    );
    addTearDown(state.dispose);

    expect(await state.initialize(), isTrue);
    expect(state.currencies.map((currency) => currency.isoCode), [
      'EUR',
      'USD',
    ]);
    expect(client.catalogRequests, 1);
    expect(cache.getCachedCatalog().catalog, {
      'usd': 'US Dollar',
      'eur': 'Euro',
    });
  });

  test(
    'conversion uses a persisted stale snapshot when the network is down',
    () async {
      final cache = await _createCache();
      final fetchedAt = DateTime.now().toUtc().subtract(
        const Duration(days: 2),
      );
      await Hive.box<String>(AppConfig.encryptedRatesBoxName).put(
        'usd',
        jsonEncode({
          'rates': {'eur': 0.9},
          'timestamp': fetchedAt.toIso8601String(),
          'fetchedAt': fetchedAt.toIso8601String(),
          'source': 'frankfurter',
        }),
      );
      final client = _OfflineExchangeClient();
      final conversion = ConversionService(client: client, cache: cache);

      final result = await conversion.convert(100, 'usd', 'eur');

      expect(result.amount, 90);
      expect(result.fromCache, isTrue);
      expect(result.rate.source, 'frankfurter');
      expect(client.latestRateRequests, 1);
    },
  );

  test(
    'update release metadata and streamed artifact verify end to end',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const pathProviderChannel = MethodChannel(
        'plugins.flutter.io/path_provider',
      );
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final temporaryDirectory = await Directory.systemTemp.createTemp(
        'openfxpedia-update-flow-',
      );
      messenger.setMockMethodCallHandler(
        pathProviderChannel,
        (call) async => temporaryDirectory.path,
      );
      addTearDown(() async {
        messenger.setMockMethodCallHandler(pathProviderChannel, null);
        await temporaryDirectory.delete(recursive: true);
      });

      final assetBody = utf8.encode('verified update payload');
      final digest = sha256.convert(assetBody).toString();
      final client = _UpdateFlowClient(
        jsonEncode([
          {
            'tag_name': 'v1.0.9',
            'draft': false,
            'prerelease': false,
            'assets': [
              {
                'name': _assetName,
                'browser_download_url': _assetUrl,
                'digest': digest,
              },
            ],
          },
        ]),
        assetBody,
      );
      final service = UpdateService(httpClient: client);

      final release = await service.fetchLatestStableRelease();
      final artifact = service.verifiedAsset(release?.data, _assetName);
      expect(artifact, isNotNull);

      final file = await service.downloadVerifiedAsset(
        uri: artifact!.uri,
        assetName: _assetName,
        digest: artifact.digest,
      );

      expect(release?.version, '1.0.9');
      expect(await file.readAsBytes(), assetBody);
      expect(file.path.endsWith('.part'), isFalse);
    },
  );
}
