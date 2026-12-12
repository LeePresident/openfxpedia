import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:openfxpedia/l10n/app_localizations.dart';
import 'package:openfxpedia/l10n/localization_delegates.dart';
import 'package:openfxpedia/providers/app_state.dart';
import 'package:openfxpedia/screens/currency_map_screen.dart';
import 'package:openfxpedia/services/cache_service.dart';
import 'package:openfxpedia/services/conversion_service.dart';
import 'package:openfxpedia/services/currency_catalog.dart';
import 'package:openfxpedia/services/exchange_client.dart';
import 'package:openfxpedia/services/favorites_service.dart';

AppState _createAppState() {
  final cache = CacheService();
  final client = ExchangeClient();
  return AppState(
    conversionService: ConversionService(client: client, cache: cache),
    catalogService: CurrencyCatalogService(client: client, cache: cache),
    favoritesService: FavoritesService(cache: cache),
    cacheService: cache,
    systemLocales: () => [const Locale('en')],
  );
}

Widget _buildMapApp(AppState state, {Locale? locale}) {
  return ChangeNotifierProvider<AppState>.value(
    value: state,
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationDelegates,
      home: CurrencyMapScreen(onBack: () {}),
    ),
  );
}

void main() {
  testWidgets('shows a neutral territorial disclaimer in English', (
    tester,
  ) async {
    final state = _createAppState();
    addTearDown(state.dispose);

    await tester.pumpWidget(_buildMapApp(state));

    expect(
      find.text(
        "Illustrative boundaries and labels are based on Natural Earth's generalized Admin 0 Map Subunits data. For disputed sovereign borders, Natural Earth defaults to de facto boundaries; alternative claims are not shown. Some subunits are cartographic, not administrative divisions. This is not an authoritative or real-time control map.",
      ),
      findsOneWidget,
    );
  });

  testWidgets('localizes the territorial disclaimer in Traditional Chinese', (
    tester,
  ) async {
    final state = _createAppState();
    addTearDown(state.dispose);

    await tester.pumpWidget(
      _buildMapApp(
        state,
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
        ),
      ),
    );

    expect(
      find.text(
        '界線與標示僅供參考，依據 Natural Earth 概化後的 Admin 0 Map Subunits 資料繪製。具爭議的主權邊界預設採用 Natural Earth 的實際控制界線；本地圖不顯示其他主張界線。部分子區域僅為製圖劃分，並非行政區劃。本地圖並非權威或即時的實際控制圖。',
      ),
      findsOneWidget,
    );
  });
}
