// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'article_model.dart';

class ArticleModelMapper extends ClassMapperBase<ArticleModel> {
  ArticleModelMapper._();

  static ArticleModelMapper? _instance;
  static ArticleModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ArticleModelMapper._());
      ResultModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ArticleModel';

  static String _$status(ArticleModel v) => v.status;
  static const Field<ArticleModel, String> _f$status = Field(
    'status',
    _$status,
  );
  static String _$copyright(ArticleModel v) => v.copyright;
  static const Field<ArticleModel, String> _f$copyright = Field(
    'copyright',
    _$copyright,
  );
  static int _$numResults(ArticleModel v) => v.numResults;
  static const Field<ArticleModel, int> _f$numResults = Field(
    'numResults',
    _$numResults,
    key: r'num_results',
  );
  static List<ResultModel> _$results(ArticleModel v) => v.results;
  static const Field<ArticleModel, List<ResultModel>> _f$results = Field(
    'results',
    _$results,
  );

  @override
  final MappableFields<ArticleModel> fields = const {
    #status: _f$status,
    #copyright: _f$copyright,
    #numResults: _f$numResults,
    #results: _f$results,
  };

  static ArticleModel _instantiate(DecodingData data) {
    return ArticleModel(
      status: data.dec(_f$status),
      copyright: data.dec(_f$copyright),
      numResults: data.dec(_f$numResults),
      results: data.dec(_f$results),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ArticleModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ArticleModel>(map);
  }

  static ArticleModel fromJson(String json) {
    return ensureInitialized().decodeJson<ArticleModel>(json);
  }
}

mixin ArticleModelMappable {
  String toJson() {
    return ArticleModelMapper.ensureInitialized().encodeJson<ArticleModel>(
      this as ArticleModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ArticleModelMapper.ensureInitialized().encodeMap<ArticleModel>(
      this as ArticleModel,
    );
  }

  ArticleModelCopyWith<ArticleModel, ArticleModel, ArticleModel> get copyWith =>
      _ArticleModelCopyWithImpl<ArticleModel, ArticleModel>(
        this as ArticleModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ArticleModelMapper.ensureInitialized().stringifyValue(
      this as ArticleModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ArticleModelMapper.ensureInitialized().equalsValue(
      this as ArticleModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ArticleModelMapper.ensureInitialized().hashValue(
      this as ArticleModel,
    );
  }
}

extension ArticleModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ArticleModel, $Out> {
  ArticleModelCopyWith<$R, ArticleModel, $Out> get $asArticleModel =>
      $base.as((v, t, t2) => _ArticleModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ArticleModelCopyWith<$R, $In extends ArticleModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    ResultModel,
    ResultModelCopyWith<$R, ResultModel, ResultModel>
  >
  get results;
  $R call({
    String? status,
    String? copyright,
    int? numResults,
    List<ResultModel>? results,
  });
  ArticleModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ArticleModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ArticleModel, $Out>
    implements ArticleModelCopyWith<$R, ArticleModel, $Out> {
  _ArticleModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ArticleModel> $mapper =
      ArticleModelMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    ResultModel,
    ResultModelCopyWith<$R, ResultModel, ResultModel>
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
    List<ResultModel>? results,
  }) => $apply(
    FieldCopyWithData({
      if (status != null) #status: status,
      if (copyright != null) #copyright: copyright,
      if (numResults != null) #numResults: numResults,
      if (results != null) #results: results,
    }),
  );
  @override
  ArticleModel $make(CopyWithData data) => ArticleModel(
    status: data.get(#status, or: $value.status),
    copyright: data.get(#copyright, or: $value.copyright),
    numResults: data.get(#numResults, or: $value.numResults),
    results: data.get(#results, or: $value.results),
  );

  @override
  ArticleModelCopyWith<$R2, ArticleModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ArticleModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

