# Changelog

All notable changes to this project are documented in this file.

## [1.0.9] - 2026-12-12

- Added an offline currency map for exploring currency usage by region.
- Improved map coverage, region lookup, cache reliability, and startup localization compatibility.
- Improved Linux release dependencies and automated bundle smoke checks.
- Updated dependencies and expanded release and platform tests.

## [1.0.8] - 2026-11-14

- Added Linux desktop support with versioned x86_64 release bundles.
- Added a multi-currency comparison screen.
- Improved currency search responsiveness with indexing and debouncing.
- Added right-to-left language support and native-language names in the language selector.
- Improved Android in-app updates and localization integration.

## [1.0.7] - 2026-10-25

- Extended historical exchange-rate charts from three months to one year.
- Added an in-app privacy statement in Settings.
- Improved exchange-rate handling, currency metadata, localization, and application state management.
- Updated Android build tooling and added automated platform smoke and release-build workflows.

## [1.0.6] - 2026-10-09

- Added historical exchange-rate charts and date-based currency conversion.
- Added a calculator for combining amounts in multiple currencies.
- Improved conversion reliability, localization, and calculator layouts on narrow screens.
- Expanded English and Chinese documentation.

## [1.0.5] - 2026-09-27

- Added major and minor currency units and coin/banknote denominations to currency details.
- Added denomination shortcuts that open the converter with the matching currency and amount.
- Added a Settings action to clear locally cached rates, currency data, and saved preferences.
- Improved Chinese localization, application performance, and automated test setup.

## [1.0.4] - 2026-08-31

- Added region flags and expandable region lists to currency details, with reliable flag display in Chinese locales.
- Added currency sorting by code or name and a favorites-only encyclopedia filter.
- Improved duplicate-launch handling and the Windows installer flow when OpenFXpedia is already running.
- Simplified currency asset conventions and polished localized interface and changelog text.

## [1.0.3] - 2026-08-09

- Added an exchange-rate API selection setting with safer conversion request handling.
- Added ISO numeric currency-code support and improved currency search, including clear-search behavior.
- Improved update-check safety and localized accessibility-test and search-bar text.

## [1.0.2] - 2026-05-25

- Use Frankfurter as the primary exchange-rate API with a reliable fallback.
- Refactored rate source handling and updated `RateInfoWidget` usage.
- Enhanced localization: cleaned up i18n keys and added localized error messages.
- Added splash screen support with dark mode and localized assets.
- Removed an obsolete Flutter CI workflow configuration and updated the README.


## [1.0.1] - 2026-04-05

- Bumped package version to `1.0.1`.
- Implemented app-wide i18n for the currency encyclopedia and related UI.

## [1.0.0] - 2026-03-15

- Bumped package version to `1.0.0`.
- Initial currency picker now uses a searchable selector (tap From/To to open the search dialog).
- Converter screen and encyclopedia icon rendering updated for edge-to-edge SVG display.
- Added bundled, copyright-safe SVG icons and a generated icon asset map.
- Added integration and unit tests (encyclopedia flow, favorites). All tests pass locally.
- Added microbenchmark harness and CI integration for p95 latency checks.
- Updated VS Code `/.vscode/launch.json` to specify `program` and `deviceId` for consistent debugging.
- Performed repo-wide comment cleanup and repaired string literal issues introduced during that pass.

### Notes

- All changes validated locally with `flutter analyze` and `flutter test`.
- The comment-cleanup edits are present in the working tree and were not auto-committed unless reviewed.
