// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdviceModel _$AdviceModelFromJson(Map<String, dynamic> json) => AdviceModel(
  advice: json['advice'] as String,
  id: (json['advice_id'] as num).toInt(),
);

Map<String, dynamic> _$AdviceModelToJson(AdviceModel instance) =>
    <String, dynamic>{'advice': instance.advice, 'advice_id': instance.id};
