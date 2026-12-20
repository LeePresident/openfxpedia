// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @history_title.
  ///
  /// In en, this message translates to:
  /// **'Rate history'**
  String get history_title;

  /// No description provided for @history_week.
  ///
  /// In en, this message translates to:
  /// **'1W'**
  String get history_week;

  /// No description provided for @history_month.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get history_month;

  /// No description provided for @history_year.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get history_year;

  /// No description provided for @history_unavailable.
  ///
  /// In en, this message translates to:
  /// **'No historical quotes available for this range. Try another date or rate source.'**
  String get history_unavailable;

  /// No description provided for @history_available.
  ///
  /// In en, this message translates to:
  /// **'Sampled quotes: {available}/{total}'**
  String history_available(int available, int total);

  /// Label for the historical conversion date picker.
  ///
  /// In en, this message translates to:
  /// **'Conversion date'**
  String get converter_date;

  /// Default conversion mode using the latest available rates.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get converter_latest;

  /// Action to leave historical conversion mode.
  ///
  /// In en, this message translates to:
  /// **'Use latest rates'**
  String get converter_use_latest;

  /// Historical lookup failed with no compatible cached rate.
  ///
  /// In en, this message translates to:
  /// **'Historical rates could not be loaded for this currency pair and date. Check your connection or try another date or rate source.'**
  String get error_historical_unavailable;

  /// The calendar date selected for historical conversion.
  ///
  /// In en, this message translates to:
  /// **'Requested date: {date}'**
  String rate_info_requested_date(String date);

  /// Actual provider quote date, which may precede the requested date.
  ///
  /// In en, this message translates to:
  /// **'Rate date: {date}'**
  String rate_info_effective_date(String date);

  /// The title of the application.
  ///
  /// In en, this message translates to:
  /// **'OpenFXpedia'**
  String get appTitle;

  /// Status shown on the startup logo screen while app data loads.
  ///
  /// In en, this message translates to:
  /// **'Loading currencies and cached rates'**
  String get startup_loading;

  /// Title shown when application initialization fails.
  ///
  /// In en, this message translates to:
  /// **'Startup failed'**
  String get startup_error_title;

  /// Label for language settings option.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language;

  /// Tooltip for clearing a search query.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clear_search;

  /// English language name.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language_english;

  /// Simplified Chinese language name.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get language_simplified_chinese;

  /// Traditional Chinese language name.
  ///
  /// In en, this message translates to:
  /// **'繁體中文'**
  String get language_traditional_chinese;

  /// Title for the converter screen.
  ///
  /// In en, this message translates to:
  /// **'Converter'**
  String get converter_title;

  /// Title for the multi-currency calculator page.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator_title;

  /// Title for the multi-currency rate comparison screen.
  ///
  /// In en, this message translates to:
  /// **'Compare rates'**
  String get comparison_title;

  /// Label for the currency used as the base of comparison rates.
  ///
  /// In en, this message translates to:
  /// **'Base currency'**
  String get comparison_base_currency;

  /// Action to choose currencies for rate comparison.
  ///
  /// In en, this message translates to:
  /// **'Select currencies'**
  String get comparison_select_currencies;

  /// Dialog title and search hint for selecting comparison currencies.
  ///
  /// In en, this message translates to:
  /// **'Choose currencies to compare'**
  String get comparison_choose_currencies;

  /// Action to finish selecting comparison currencies.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get comparison_done;

  /// Currency column heading in the comparison table.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get comparison_currency;

  /// Rate column heading in the comparison table.
  ///
  /// In en, this message translates to:
  /// **'Rate per 1 {base}'**
  String comparison_rate_for_base(String base);

  /// Displayed when a selected currency has no quote in the rate snapshot.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get comparison_no_rate;

  /// Prompt shown when no comparison currencies are selected.
  ///
  /// In en, this message translates to:
  /// **'Choose currencies above to see rates.'**
  String get comparison_empty;

  /// No description provided for @calculator_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get calculator_amount;

  /// No description provided for @calculator_currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get calculator_currency;

  /// No description provided for @calculator_result_currency.
  ///
  /// In en, this message translates to:
  /// **'Result currency'**
  String get calculator_result_currency;

  /// No description provided for @calculator_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get calculator_total;

  /// No description provided for @calculator_add_entry.
  ///
  /// In en, this message translates to:
  /// **'Add amount'**
  String get calculator_add_entry;

  /// No description provided for @calculator_remove_entry.
  ///
  /// In en, this message translates to:
  /// **'Remove amount'**
  String get calculator_remove_entry;

  /// No description provided for @calculator_entry.
  ///
  /// In en, this message translates to:
  /// **'Amount {number}'**
  String calculator_entry(int number);

  /// No description provided for @calculator_no_entries.
  ///
  /// In en, this message translates to:
  /// **'Add an amount to calculate a total.'**
  String get calculator_no_entries;

  /// No description provided for @calculator_date.
  ///
  /// In en, this message translates to:
  /// **'Rate date'**
  String get calculator_date;

  /// No description provided for @calculator_latest.
  ///
  /// In en, this message translates to:
  /// **'Latest rates'**
  String get calculator_latest;

  /// No description provided for @calculator_use_latest.
  ///
  /// In en, this message translates to:
  /// **'Use latest rates'**
  String get calculator_use_latest;

  /// Title for the encyclopedia screen.
  ///
  /// In en, this message translates to:
  /// **'Encyclopedia'**
  String get encyclopedia_title;

  /// Title for the additional destinations screen and navigation item.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more_title;

  /// No description provided for @map_title.
  ///
  /// In en, this message translates to:
  /// **'Currency map'**
  String get map_title;

  /// No description provided for @map_choose_currency.
  ///
  /// In en, this message translates to:
  /// **'Search for a currency'**
  String get map_choose_currency;

  /// No description provided for @map_clear_currency.
  ///
  /// In en, this message translates to:
  /// **'Clear currency selection'**
  String get map_clear_currency;

  /// No description provided for @map_find_region.
  ///
  /// In en, this message translates to:
  /// **'Find a country or region'**
  String get map_find_region;

  /// No description provided for @map_search_region.
  ///
  /// In en, this message translates to:
  /// **'Search countries and regions'**
  String get map_search_region;

  /// No description provided for @map_no_regions.
  ///
  /// In en, this message translates to:
  /// **'No matching countries or regions'**
  String get map_no_regions;

  /// No description provided for @map_instructions.
  ///
  /// In en, this message translates to:
  /// **'Select a country or region on the map, or search for a currency to highlight where it is used.'**
  String get map_instructions;

  /// No description provided for @map_catalog_note.
  ///
  /// In en, this message translates to:
  /// **'Currency usage follows the app\'s catalog. Small territories may be easier to find using search.'**
  String get map_catalog_note;

  /// Disclaimer that map boundaries and labels do not imply a position on territorial disputes.
  ///
  /// In en, this message translates to:
  /// **'Illustrative boundaries and labels are based on Natural Earth\'s generalized Admin 0 Map Subunits data. For disputed sovereign borders, Natural Earth defaults to de facto boundaries; alternative claims are not shown. Some subunits are cartographic, not administrative divisions. This is not an authoritative or real-time control map.'**
  String get map_territorial_disclaimer;

  /// Localized name for Antarctica on the currency map.
  ///
  /// In en, this message translates to:
  /// **'Antarctica'**
  String get map_antarctica;

  /// No description provided for @map_no_currency.
  ///
  /// In en, this message translates to:
  /// **'No currency is listed for this region.'**
  String get map_no_currency;

  /// No description provided for @map_no_map.
  ///
  /// In en, this message translates to:
  /// **'Could not load the offline map.'**
  String get map_no_map;

  /// No description provided for @map_zoom_in.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get map_zoom_in;

  /// No description provided for @map_zoom_out.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get map_zoom_out;

  /// No description provided for @map_reset_zoom.
  ///
  /// In en, this message translates to:
  /// **'Reset map'**
  String get map_reset_zoom;

  /// No description provided for @map_currency_regions.
  ///
  /// In en, this message translates to:
  /// **'Catalog regions using this currency'**
  String get map_currency_regions;

  /// No description provided for @map_legend_usage.
  ///
  /// In en, this message translates to:
  /// **'Currency use'**
  String get map_legend_usage;

  /// No description provided for @map_legend_selected.
  ///
  /// In en, this message translates to:
  /// **'Selected region'**
  String get map_legend_selected;

  /// Title for the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// Label for theme settings option.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settings_theme;

  /// Label for exchange rate API source settings option.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate API'**
  String get settings_exchange_api_source;

  /// Dialog title for selecting an exchange rate API source.
  ///
  /// In en, this message translates to:
  /// **'Select exchange rate API'**
  String get settings_select_exchange_api_source;

  /// Option to automatically choose the exchange rate API source.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get settings_exchange_api_source_auto;

  /// Label for app version display in settings.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get settings_app_version;

  /// Label for checking updates option.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get settings_check_updates;

  /// Label for viewing changelogs.
  ///
  /// In en, this message translates to:
  /// **'Change log'**
  String get settings_changelogs;

  /// Subtitle explaining the changelogs feature.
  ///
  /// In en, this message translates to:
  /// **'View a concise change log for every version'**
  String get settings_changelogs_subtitle;

  /// Label for license information.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get settings_license;

  /// Label for viewing the privacy statement.
  ///
  /// In en, this message translates to:
  /// **'Privacy statement'**
  String get settings_privacy;

  /// Privacy statement paragraph about accounts and personal data collection.
  ///
  /// In en, this message translates to:
  /// **'OpenFXpedia does not require an account and does not collect names, email addresses, payment information, contacts, location, camera, microphone, or advertising identifiers. The app does not include analytics, advertising, crash-reporting, or user-tracking SDKs.'**
  String get privacy_statement_no_account;

  /// Privacy statement paragraph about network requests and connection metadata.
  ///
  /// In en, this message translates to:
  /// **'The app makes HTTPS requests to the configured exchange-rate and currency-catalog providers. These requests include the selected currency codes needed to retrieve rates and catalog data. The app also contacts the OpenFXpedia GitHub repository when you check for updates. External providers and GitHub may receive normal connection metadata such as your IP address according to their own privacy policies.'**
  String get privacy_statement_network;

  /// Privacy statement paragraph about locally stored and encrypted data.
  ///
  /// In en, this message translates to:
  /// **'Rates and currency catalog data are cached locally for offline use. Favorites and app preferences are also stored locally. These Hive data boxes are encrypted with a randomly generated key stored in the app-support directory. Encryption protects stored data from casual inspection, but the key is stored locally rather than in a hardware-backed vault, so it does not protect data on a device that is already compromised or unlocked by an attacker.'**
  String get privacy_statement_local_storage;

  /// Privacy statement paragraph explaining deletion of locally stored data.
  ///
  /// In en, this message translates to:
  /// **'To delete locally stored rates, catalog data, favorites, and preferences, open Settings and choose Clear local data. Clearing local data retains the encryption key so any future cached data remains encrypted. Uninstalling the app removes its application data according to the operating system\'s normal uninstall behavior.'**
  String get privacy_statement_data_deletion;

  /// Privacy statement paragraph about Android permission, network security, and updates.
  ///
  /// In en, this message translates to:
  /// **'The Android app requests only the INTERNET permission. Network communication uses HTTPS, and update files are downloaded only after their GitHub release URL and SHA-256 digest have been checked against GitHub release metadata. This detects incorrect or corrupted downloads; it is not an independent publisher signature, so a compromised release source remains outside the app\'s trust boundary. No personal data is intentionally included in exchange-rate requests or update checks.'**
  String get privacy_statement_android;

  /// Label for clearing local data.
  ///
  /// In en, this message translates to:
  /// **'Clear local data'**
  String get settings_clear_local_data;

  /// Explains the data removed.
  ///
  /// In en, this message translates to:
  /// **'Delete cached rates, catalog data, favorites, and preferences'**
  String get settings_clear_local_data_subtitle;

  /// Clear-data confirmation title.
  ///
  /// In en, this message translates to:
  /// **'Clear local data?'**
  String get settings_clear_local_data_title;

  /// Clear-data confirmation message.
  ///
  /// In en, this message translates to:
  /// **'This deletes cached rates, catalog data, favorites, and preferences from this device.'**
  String get settings_clear_local_data_message;

  /// Clear-data confirmation action.
  ///
  /// In en, this message translates to:
  /// **'Clear data'**
  String get settings_clear_local_data_confirm;

  /// Clear-data completion message.
  ///
  /// In en, this message translates to:
  /// **'Local data cleared'**
  String get settings_clear_local_data_done;

  /// Clear-data failure message.
  ///
  /// In en, this message translates to:
  /// **'Could not clear local data'**
  String get settings_clear_local_data_failed;

  /// Dialog title for selecting a theme.
  ///
  /// In en, this message translates to:
  /// **'Select theme'**
  String get settings_select_theme;

  /// Theme option for system/auto theme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settings_system;

  /// Theme option for light theme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settings_light;

  /// Theme option for dark theme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settings_dark;

  /// Dialog title for language selection.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get settings_language_dialog_title;

  /// Dialog subtitle for language selection.
  ///
  /// In en, this message translates to:
  /// **'Choose the app language.'**
  String get settings_language_dialog_subtitle;

  /// Title for the currency converter.
  ///
  /// In en, this message translates to:
  /// **'Currency Converter'**
  String get converter_currency_title;

  /// Label for refreshing exchange rates button.
  ///
  /// In en, this message translates to:
  /// **'Refresh rates'**
  String get converter_refresh_rates;

  /// Label for favorites feature in converter.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get converter_favorites;

  /// Label for the 'from' currency field.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get converter_from;

  /// Label for the 'to' currency field.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get converter_to;

  /// Hint text for the 'from' currency input field.
  ///
  /// In en, this message translates to:
  /// **'From currency...'**
  String get converter_from_hint;

  /// Hint text for the 'to' currency input field.
  ///
  /// In en, this message translates to:
  /// **'To currency...'**
  String get converter_to_hint;

  /// Label for button to swap from and to currencies.
  ///
  /// In en, this message translates to:
  /// **'Swap currencies'**
  String get converter_swap;

  /// Message prompting user to select currencies.
  ///
  /// In en, this message translates to:
  /// **'Select source and target currencies to start converting.'**
  String get converter_choose_pair;

  /// Prompt asking which field to fill with selected currency.
  ///
  /// In en, this message translates to:
  /// **'Use this as the source or target currency?'**
  String get converter_currency_prompt;

  /// Label for cancel button in converter.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get converter_cancel;

  /// Label for 'from' field in currency selection dialog.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get converter_from_field;

  /// Label for 'to' field in currency selection dialog.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get converter_to_field;

  /// Label for the amount input field.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount_label;

  /// Title for the currency encyclopedia.
  ///
  /// In en, this message translates to:
  /// **'Currency Encyclopedia'**
  String get encyclopedia_currency_title;

  /// Hint text for currency search field.
  ///
  /// In en, this message translates to:
  /// **'Search currencies...'**
  String get encyclopedia_search;

  /// Message when no currencies match the search.
  ///
  /// In en, this message translates to:
  /// **'No currencies found.'**
  String get encyclopedia_not_found;

  /// Tooltip for the currency sorting menu.
  ///
  /// In en, this message translates to:
  /// **'Sort currencies'**
  String get encyclopedia_sort;

  /// Sort currencies by ISO code in ascending order.
  ///
  /// In en, this message translates to:
  /// **'Code (A-Z)'**
  String get encyclopedia_sort_code_ascending;

  /// Sort currencies by ISO code in descending order.
  ///
  /// In en, this message translates to:
  /// **'Code (Z-A)'**
  String get encyclopedia_sort_code_descending;

  /// Sort currencies by name in ascending order.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get encyclopedia_sort_name_ascending;

  /// Sort currencies by name in descending order.
  ///
  /// In en, this message translates to:
  /// **'Name (Z-A)'**
  String get encyclopedia_sort_name_descending;

  /// Tooltip for toggling the favorites-only filter.
  ///
  /// In en, this message translates to:
  /// **'Show favorites only'**
  String get encyclopedia_favorites_only;

  /// Label for adding currency to favorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favorites_add;

  /// Label for removing currency from favorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get favorites_remove;

  /// Label for cancel button in detail view.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get detail_cancel;

  /// Label for 'from' field in detail view.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get detail_from_field;

  /// Label for 'to' field in detail view.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get detail_to_field;

  /// Prompt in detail view for field selection.
  ///
  /// In en, this message translates to:
  /// **'Use this as the source or target currency?'**
  String get detail_currency_prompt;

  /// Label for removing favorite in detail view.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get detail_remove_favorite;

  /// Label for adding favorite in detail view.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get detail_add_favorite;

  /// Label for ISO currency code in detail view.
  ///
  /// In en, this message translates to:
  /// **'ISO Code'**
  String get detail_iso_code;

  /// Label for ISO 4217 numeric currency code in detail view.
  ///
  /// In en, this message translates to:
  /// **'ISO numeric code'**
  String get detail_iso_numeric;

  /// Label for currency name in detail view.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get detail_name;

  /// Label for currency symbol in detail view.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get detail_symbol;

  /// Label for regions where currency is used.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get detail_regions;

  /// Expand the full list of currency regions.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get detail_show_more_regions;

  /// Collapse the currency regions list.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get detail_show_less_regions;

  /// Label for currency description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get detail_description;

  /// Label for coin denominations in detail view.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get detail_coins;

  /// Label for banknote denominations in detail view.
  ///
  /// In en, this message translates to:
  /// **'Banknotes'**
  String get detail_banknotes;

  /// Label for major and minor currency units in detail view.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get detail_units;

  /// Major unit, minor unit, and minor-units-per-major ratio.
  ///
  /// In en, this message translates to:
  /// **'{majorUnit} / {minorUnit} (1:{ratio})'**
  String detail_unit_summary(String majorUnit, String minorUnit, int ratio);

  /// Major currency unit when the currency has no minor unit.
  ///
  /// In en, this message translates to:
  /// **'{majorUnit} (no minor unit)'**
  String detail_unit_summary_no_minor(String majorUnit);

  /// Message explaining that Panama uses US dollar banknotes instead of Balboa banknotes.
  ///
  /// In en, this message translates to:
  /// **'No Balboa banknotes; US dollar banknotes are used instead'**
  String get detail_pab_no_banknotes;

  /// Message explaining that Somali Shilling coins do not currently circulate.
  ///
  /// In en, this message translates to:
  /// **'No Somali Shilling coins currently circulate'**
  String get detail_sos_no_coins;

  /// Message explaining that Vietnamese đồng coins do not currently circulate.
  ///
  /// In en, this message translates to:
  /// **'No Vietnamese đồng coins currently circulate'**
  String get detail_vnd_no_coins;

  /// Label for convert button in detail view.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get detail_convert;

  /// Title for update available dialog.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get update_available;

  /// Label for cancel button in update dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get update_cancel;

  /// Label for download button in update dialog.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get update_download;

  /// Body text for the update download confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is available.\n\nDownload {assetName} for this device from GitHub Releases?'**
  String update_download_prompt(String version, String assetName);

  /// Message shown when the app cannot determine the latest stable release version.
  ///
  /// In en, this message translates to:
  /// **'Unable to determine the latest stable release from GitHub.'**
  String get update_latest_release_unavailable;

  /// Message shown when no matching release asset exists for the current device.
  ///
  /// In en, this message translates to:
  /// **'No download is available for this device on GitHub Releases.'**
  String get update_asset_not_found;

  /// Message shown when opening the external release download URL fails.
  ///
  /// In en, this message translates to:
  /// **'Could not open the GitHub release download link.'**
  String get update_open_download_failed;

  /// Message shown when the device type is unsupported for direct release downloads.
  ///
  /// In en, this message translates to:
  /// **'This device does not support direct release downloads.'**
  String get update_direct_download_unsupported;

  /// Message indicating app is up to date.
  ///
  /// In en, this message translates to:
  /// **'You are on the latest version'**
  String get update_latest;

  /// Message shown when the app is already on the latest version.
  ///
  /// In en, this message translates to:
  /// **'You are on the latest version ({version}).'**
  String settings_latest_version(String version);

  /// Message shown while refreshing exchange rates.
  ///
  /// In en, this message translates to:
  /// **'Refreshing rates...'**
  String get rate_info_refreshing;

  /// Label indicating the rate is from cache.
  ///
  /// In en, this message translates to:
  /// **'cached'**
  String get rate_info_cached;

  /// Label indicating the rate was fetched online rather than loaded from cache.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get rate_info_live;

  /// Label prefix for the rate source.
  ///
  /// In en, this message translates to:
  /// **'Source:'**
  String get rate_info_source_prefix;

  /// Name of the Frankfurter exchange rate provider.
  ///
  /// In en, this message translates to:
  /// **'Frankfurter'**
  String get provider_frankfurter;

  /// Name of the Exchange API provider.
  ///
  /// In en, this message translates to:
  /// **'Exchange API'**
  String get provider_exchange_api;

  /// Disclaimer about exchange rate accuracy.
  ///
  /// In en, this message translates to:
  /// **'Exchange rates are for reference only.'**
  String get rate_info_disclaimer;

  /// Error message when network is unavailable.
  ///
  /// In en, this message translates to:
  /// **'Network error — unable to reach the server. Please check your internet connection and try again.'**
  String get error_network_unavailable;

  /// Error message when service is unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach the remote service right now. Please try again later.'**
  String get error_service_unavailable;

  /// Generic error message.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get error_generic;

  /// Label used in the UI for the pick control (e.g. dropdown header).
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get pick;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
