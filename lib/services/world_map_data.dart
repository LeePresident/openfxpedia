import 'dart:convert';
import 'dart:ui';

import 'package:flutter/services.dart';

typedef _GeoPoint = (double, double);
typedef _GeoSegment = (_GeoPoint, _GeoPoint);

// The catalog explicitly includes these territories in their parent regions.
const _includedTerritories = <String, Set<String>>{
  'FI': {'AX'},
  'FR': {'BL', 'GF', 'GP', 'MF', 'MQ', 'PM', 'RE', 'YT'},
};

Set<String> mapCodesForCatalogRegion(String code) => {
  code,
  ...?_includedTerritories[code],
};

class MapRegion {
  MapRegion({required this.name, required this.code, required this.path})
    : bounds = path.getBounds();

  final String name;
  final String? code;
  final Path path;
  final Rect bounds;

  bool contains(Offset point) => bounds.contains(point) && path.contains(point);

  bool needsMarker(double mapUnitsPerPixel) =>
      code != null &&
      bounds.width < 8 * mapUnitsPerPixel &&
      bounds.height < 8 * mapUnitsPerPixel;
}

class WorldMapData {
  WorldMapData(this.regions) : mapShapes = _buildMapShapes(regions);

  WorldMapData._withSharedBoundaries(
    this.regions,
    Map<int, Set<int>> boundaries,
  ) : mapShapes = _buildMapShapes(regions, boundaries);

  final List<MapRegion> regions;
  final List<MapRegion> mapShapes;

  static List<MapRegion> _buildMapShapes(
    List<MapRegion> regions, [
    Map<int, Set<int>>? sharedBoundaries,
  ]) {
    final grouped = <String, List<(int, MapRegion)>>{};
    final ungrouped = <MapRegion>[];
    for (var index = 0; index < regions.length; index++) {
      final region = regions[index];
      final code = region.code;
      if (code == null) {
        ungrouped.add(region);
      } else {
        grouped.putIfAbsent(code, () => []).add((index, region));
      }
    }

    final merged = <MapRegion>[];
    for (final entry in grouped.entries) {
      final regionsForCode = entry.value;
      if (sharedBoundaries == null) {
        var path = regionsForCode.first.$2.path;
        for (final (_, region) in regionsForCode.skip(1)) {
          path = Path.combine(PathOperation.union, path, region.path);
        }
        merged.add(
          MapRegion(
            name: regionsForCode.first.$2.name,
            code: entry.key,
            path: path,
          ),
        );
        continue;
      }

      final path = Path()..fillType = PathFillType.evenOdd;
      for (final component in _boundaryComponents(
        regionsForCode,
        sharedBoundaries,
      )) {
        var componentPath = component.first.$2.path;
        for (final (_, region) in component.skip(1)) {
          componentPath = Path.combine(
            PathOperation.union,
            componentPath,
            region.path,
          );
        }
        path.addPath(componentPath, Offset.zero);
      }
      merged.add(
        MapRegion(
          name: regionsForCode.first.$2.name,
          code: entry.key,
          path: path,
        ),
      );
    }

    return [...merged, ...ungrouped];
  }

  static List<List<(int, MapRegion)>> _boundaryComponents(
    List<(int, MapRegion)> regionsForCode,
    Map<int, Set<int>> sharedBoundaries,
  ) {
    final regionByIndex = Map<int, MapRegion>.fromEntries(
      regionsForCode.map((item) => MapEntry(item.$1, item.$2)),
    );
    final pending = regionByIndex.keys.toSet();
    final components = <List<(int, MapRegion)>>[];
    while (pending.isNotEmpty) {
      final indices = <int>[];
      final queue = <int>[pending.first];
      pending.remove(queue.first);
      while (queue.isNotEmpty) {
        final index = queue.removeLast();
        indices.add(index);
        for (final neighbor in sharedBoundaries[index] ?? const <int>{}) {
          if (pending.remove(neighbor)) {
            queue.add(neighbor);
          }
        }
      }
      components.add([
        for (final index in indices) (index, regionByIndex[index]!),
      ]);
    }
    return components;
  }

  List<MapRegion> regionsAt(Offset point, {required double mapUnitsPerPixel}) {
    final nearby = <(MapRegion, double)>[];
    final exact = <MapRegion>[];
    for (final region in regions.reversed) {
      if (region.contains(point)) exact.add(region);
      if (region.needsMarker(mapUnitsPerPixel)) {
        final distance = (region.bounds.center - point).distance;
        if (distance <= 12 * mapUnitsPerPixel) {
          nearby.add((region, distance));
        }
      }
    }
    nearby.sort((a, b) => a.$2.compareTo(b.$2));
    final seen = <String>{};
    return [
      for (final region in [...nearby.map((item) => item.$1), ...exact])
        if (seen.add(region.code ?? region.name)) region,
    ];
  }

  static Future<WorldMapData> load({AssetBundle? bundle}) async {
    final json = await (bundle ?? rootBundle).loadString(
      'assets/data/world-map-50m.json',
    );
    return WorldMapData.fromJson(json);
  }

  factory WorldMapData.fromJson(String source) {
    final features = jsonDecode(source) as List<dynamic>;
    final sharedBoundaries = _findSharedBoundaries(features);
    final regions = features
        .map((item) {
          final feature = item as Map<String, dynamic>;
          final geometry = feature['geometry'] as Map<String, dynamic>;
          final polygons = _polygonsFor(geometry);
          final path = Path()..fillType = PathFillType.evenOdd;
          for (final polygon in polygons) {
            for (final ring in polygon as List<dynamic>) {
              var first = true;
              for (final coordinate in ring as List<dynamic>) {
                final pair = coordinate as List<dynamic>;
                final x = (pair[0] as num).toDouble() + 180;
                final y = 90 - (pair[1] as num).toDouble();
                if (first) {
                  path.moveTo(x, y);
                  first = false;
                } else {
                  path.lineTo(x, y);
                }
              }
              path.close();
            }
          }
          return MapRegion(
            name: feature['name'] as String,
            code: feature['code'] as String?,
            path: path,
          );
        })
        .toList(growable: false);
    return WorldMapData._withSharedBoundaries(regions, sharedBoundaries);
  }

  static Map<int, Set<int>> _findSharedBoundaries(List<dynamic> features) {
    final codeCounts = <String, int>{};
    for (final item in features) {
      final feature = item as Map<String, dynamic>;
      final code = feature['code'];
      if (code is String) {
        codeCounts.update(code, (count) => count + 1, ifAbsent: () => 1);
      }
    }

    final seenSegments = <String, Map<_GeoSegment, int>>{};
    final neighbors = <int, Set<int>>{};
    for (var featureIndex = 0; featureIndex < features.length; featureIndex++) {
      final feature = features[featureIndex] as Map<String, dynamic>;
      final code = feature['code'];
      if (code is! String || codeCounts[code] == 1) continue;

      final geometry = feature['geometry'] as Map<String, dynamic>;
      final polygons = _polygonsFor(geometry);
      final segments = seenSegments.putIfAbsent(code, () => {});
      for (final polygon in polygons) {
        for (final ring in polygon as List<dynamic>) {
          for (var index = 0; index < ring.length; index++) {
            final start = ring[index] as List<dynamic>;
            final end = ring[(index + 1) % ring.length] as List<dynamic>;
            final first = (
              (start[0] as num).toDouble(),
              (start[1] as num).toDouble(),
            );
            final second = (
              (end[0] as num).toDouble(),
              (end[1] as num).toDouble(),
            );
            if (first == second) continue;
            final segment = _pointBefore(first, second)
                ? (first, second)
                : (second, first);
            final previousOwner = segments.putIfAbsent(
              segment,
              () => featureIndex,
            );
            if (previousOwner == featureIndex) continue;
            neighbors.putIfAbsent(featureIndex, () => {}).add(previousOwner);
            neighbors.putIfAbsent(previousOwner, () => {}).add(featureIndex);
          }
        }
      }
    }
    return neighbors;
  }

  static List<dynamic> _polygonsFor(Map<String, dynamic> geometry) {
    final coordinates = geometry['coordinates'] as List<dynamic>;
    return switch (geometry['type']) {
      'Polygon' => [coordinates],
      'MultiPolygon' => coordinates,
      _ => throw FormatException(
        'Unsupported map geometry: ${geometry['type']}',
      ),
    };
  }

  static bool _pointBefore(_GeoPoint first, _GeoPoint second) =>
      first.$1 < second.$1 || (first.$1 == second.$1 && first.$2 < second.$2);
}
