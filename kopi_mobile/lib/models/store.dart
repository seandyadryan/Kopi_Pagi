class Store {
  const Store({
    required this.id,
    required this.name,
    required this.distanceKm,
    required this.isNearest,
    required this.isBusy,
  });

  final int id;
  final String name;
  final double distanceKm;
  final bool isNearest;
  final bool isBusy;

  factory Store.fromJson(Map<String, dynamic> json) {
    return Store(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '-',
      distanceKm: (json['distance_km'] as num? ?? 0).toDouble(),
      isNearest: json['is_nearest'] as bool? ?? false,
      isBusy: json['is_busy'] as bool? ?? false,
    );
  }
}
