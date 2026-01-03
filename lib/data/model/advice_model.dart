import 'package:equatable/equatable.dart';
import '../../domain/model/advice_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'advice_model.g.dart';

@JsonSerializable()
class AdviceModel extends Equatable {
  final String advice;
  @JsonKey(name: 'advice_id')
  final int id;

  const AdviceModel({required this.advice, required this.id});

  factory AdviceModel.fromJson(Map<String, dynamic> json) =>
      _$AdviceModelFromJson(json);

  Map<String, dynamic> toJson() => _$AdviceModelToJson(this);

  AdviceEntity toEntity() => AdviceEntity(advice: advice, id: id);

  @override
  List<Object?> get props => [id, advice];
}
