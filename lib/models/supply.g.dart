// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supply.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SupplyImpl _$$SupplyImplFromJson(Map<String, dynamic> json) => _$SupplyImpl(
  id: json['id'] as String,
  medicationId: json['medication_id'] as String,
  pillsAtPurchase: (json['pills_at_purchase'] as num).toDouble(),
  currentPills: (json['current_pills'] as num).toDouble(),
  purchaseDate: DateTime.parse(json['purchase_date'] as String),
  refillThresholdDays: (json['refill_threshold_days'] as num?)?.toInt() ?? 7,
  packageUnits: (json['package_units'] as num?)?.toInt(),
  packageLabel: json['package_label'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$$SupplyImplToJson(_$SupplyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medication_id': instance.medicationId,
      'pills_at_purchase': instance.pillsAtPurchase,
      'current_pills': instance.currentPills,
      'purchase_date': instance.purchaseDate.toIso8601String(),
      'refill_threshold_days': instance.refillThresholdDays,
      'package_units': instance.packageUnits,
      'package_label': instance.packageLabel,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
