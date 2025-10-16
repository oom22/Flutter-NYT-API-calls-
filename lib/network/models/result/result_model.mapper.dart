// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'result_model.dart';

class ResultModelMapper extends ClassMapperBase<ResultModel> {
  ResultModelMapper._();

  static ResultModelMapper? _instance;
  static ResultModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ResultModelMapper._());
      ArticleModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ResultModel';

  static String _$status(ResultModel v) => v.status;
  static const Field<ResultModel, String> _f$status = Field('status', _$status);
  static String _$copyright(ResultModel v) => v.copyright;
  static const Field<ResultModel, String> _f$copyright = Field(
    'copyright',
    _$copyright,
  );
  static int _$numResults(ResultModel v) => v.numResults;
  static const Field<ResultModel, int> _f$numResults = Field(
    'numResults',
    _$numResults,
    key: r'num_results',
  );
  static List<ArticleModel> _$results(ResultModel v) => v.results;
  static const Field<ResultModel, List<ArticleModel>> _f$results = Field(
    'results',
    _$results,
  );

  @override
  final MappableFields<ResultModel> fields = const {
    #status: _f$status,
    #copyright: _f$copyright,
    #numResults: _f$numResults,
    #results: _f$results,
  };

  static ResultModel _instantiate(DecodingData data) {
    return ResultModel(
      status: data.dec(_f$status),
      copyright: data.dec(_f$copyright),
      numResults: data.dec(_f$numResults),
      results: data.dec(_f$results),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ResultModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ResultModel>(map);
  }

  static ResultModel fromJson(String json) {
    return ensureInitialized().decodeJson<ResultModel>(json);
  }
}

mixin ResultModelMappable {
  String toJson() {
    return ResultModelMapper.ensureInitialized().encodeJson<ResultModel>(
      this as ResultModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ResultModelMapper.ensureInitialized().encodeMap<ResultModel>(
      this as ResultModel,
    );
  }

  ResultModelCopyWith<ResultModel, ResultModel, ResultModel> get copyWith =>
      _ResultModelCopyWithImpl<ResultModel, ResultModel>(
        this as ResultModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ResultModelMapper.ensureInitialized().stringifyValue(
      this as ResultModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ResultModelMapper.ensureInitialized().equalsValue(
      this as ResultModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ResultModelMapper.ensureInitialized().hashValue(this as ResultModel);
  }
}

extension ResultModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ResultModel, $Out> {
  ResultModelCopyWith<$R, ResultModel, $Out> get $asResultModel =>
      $base.as((v, t, t2) => _ResultModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ResultModelCopyWith<$R, $In extends ResultModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    ArticleModel,
    ArticleModelCopyWith<$R, ArticleModel, ArticleModel>
  >
  get results;
  $R call({
    String? status,
    String? copyright,
    int? numResults,
    List<ArticleModel>? results,
  });
  ResultModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ResultModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ResultModel, $Out>
    implements ResultModelCopyWith<$R, ResultModel, $Out> {
  _ResultModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ResultModel> $mapper =
      ResultModelMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    ArticleModel,
    ArticleModelCopyWith<$R, ArticleModel, ArticleModel>
  >
  get results => ListCopyWith(
    $value.results,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(results: v),
  );
  @override
  $R call({
    String? status,
    String? copyright,
    int? numResults,
    List<ArticleModel>? results,
  }) => $apply(
    FieldCopyWithData({
      if (status != null) #status: status,
      if (copyright != null) #copyright: copyright,
      if (numResults != null) #numResults: numResults,
      if (results != null) #results: results,
    }),
  );
  @override
  ResultModel $make(CopyWithData data) => ResultModel(
    status: data.get(#status, or: $value.status),
    copyright: data.get(#copyright, or: $value.copyright),
    numResults: data.get(#numResults, or: $value.numResults),
    results: data.get(#results, or: $value.results),
  );

  @override
  ResultModelCopyWith<$R2, ResultModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ResultModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

