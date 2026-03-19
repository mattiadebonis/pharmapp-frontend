import 'package:freezed_annotation/freezed_annotation.dart';

part 'supply.freezed.dart';
part 'supply.g.dart';

enum SupplyLevel { ok, warning, critical }

@freezed
class Supply with _$Supply {
  const Supply._();

  const factory Supply({
    required String id,
    required String medicationId,
    required double pillsAtPurchase,
    required double currentPills,
    required DateTime purchaseDate,
    @Default(7) int refillThresholdDays,
    int? packageUnits,
    String? packageLabel,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Supply;

  factory Supply.fromJson(Map<String, dynamic> json) =>
      _$SupplyFromJson(json);

  /// Estimated days remaining given a daily dose rate.
  int estimatedDaysRemaining(double pillsPerDay) {
    if (pillsPerDay <= 0) return 999;
    return (currentPills / pillsPerDay).floor();
  }

  /// Supply level: ok, warning, critical.
  SupplyLevel level(double pillsPerDay) {
    final days = estimatedDaysRemaining(pillsPerDay);
    if (days <= 3) return SupplyLevel.critical;
    if (days <= refillThresholdDays) return SupplyLevel.warning;
    return SupplyLevel.ok;
  }
}
