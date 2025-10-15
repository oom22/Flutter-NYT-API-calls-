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
      MediaModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ResultModel';

  static String? _$column(ResultModel v) => v.column;
  static const Field<ResultModel, String> _f$column = Field(
    'column',
    _$column,
    opt: true,
  );
  static String? _$id(ResultModel v) => v.id;
  static const Field<ResultModel, String> _f$id = Field('id', _$id, opt: true);
  static String? _$url(ResultModel v) => v.url;
  static const Field<ResultModel, String> _f$url = Field(
    'url',
    _$url,
    opt: true,
  );
  static String? _$source(ResultModel v) => v.source;
  static const Field<ResultModel, String> _f$source = Field(
    'source',
    _$source,
    opt: true,
  );
  static String? _$publishedDate(ResultModel v) => v.publishedDate;
  static const Field<ResultModel, String> _f$publishedDate = Field(
    'publishedDate',
    _$publishedDate,
    key: r'published_date',
    opt: true,
  );
  static String? _$section(ResultModel v) => v.section;
  static const Field<ResultModel, String> _f$section = Field(
    'section',
    _$section,
    opt: true,
  );
  static String? _$subsection(ResultModel v) => v.subsection;
  static const Field<ResultModel, String> _f$subsection = Field(
    'subsection',
    _$subsection,
    opt: true,
  );
  static String? _$byline(ResultModel v) => v.byline;
  static const Field<ResultModel, String> _f$byline = Field(
    'byline',
    _$byline,
    opt: true,
  );
  static String? _$type(ResultModel v) => v.type;
  static const Field<ResultModel, String> _f$type = Field(
    'type',
    _$type,
    opt: true,
  );
  static String? _$title(ResultModel v) => v.title;
  static const Field<ResultModel, String> _f$title = Field(
    'title',
    _$title,
    opt: true,
  );
  static String? _$abstract(ResultModel v) => v.abstract;
  static const Field<ResultModel, String> _f$abstract = Field(
    'abstract',
    _$abstract,
    opt: true,
  );
  static List<String>? _$desFacet(ResultModel v) => v.desFacet;
  static const Field<ResultModel, List<String>> _f$desFacet = Field(
    'desFacet',
    _$desFacet,
    opt: true,
  );
  static List<MediaModel>? _$media(ResultModel v) => v.media;
  static const Field<ResultModel, List<MediaModel>> _f$media = Field(
    'media',
    _$media,
    opt: true,
  );

  @override
  final MappableFields<ResultModel> fields = const {
    #column: _f$column,
    #id: _f$id,
    #url: _f$url,
    #source: _f$source,
    #publishedDate: _f$publishedDate,
    #section: _f$section,
    #subsection: _f$subsection,
    #byline: _f$byline,
    #type: _f$type,
    #title: _f$title,
    #abstract: _f$abstract,
    #desFacet: _f$desFacet,
    #media: _f$media,
  };

  static ResultModel _instantiate(DecodingData data) {
    return ResultModel(
      column: data.dec(_f$column),
      id: data.dec(_f$id),
      url: data.dec(_f$url),
      source: data.dec(_f$source),
      publishedDate: data.dec(_f$publishedDate),
      section: data.dec(_f$section),
      subsection: data.dec(_f$subsection),
      byline: data.dec(_f$byline),
      type: data.dec(_f$type),
      title: data.dec(_f$title),
      abstract: data.dec(_f$abstract),
      desFacet: data.dec(_f$desFacet),
      media: data.dec(_f$media),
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
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>>? get desFacet;
  ListCopyWith<$R, MediaModel, MediaModelCopyWith<$R, MediaModel, MediaModel>>?
  get media;
  $R call({
    String? column,
    String? id,
    String? url,
    String? source,
    String? publishedDate,
    String? section,
    String? subsection,
    String? byline,
    String? type,
    String? title,
    String? abstract,
    List<String>? desFacet,
    List<MediaModel>? media,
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
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>>? get desFacet =>
      $value.desFacet != null
      ? ListCopyWith(
          $value.desFacet!,
          (v, t) => ObjectCopyWith(v, $identity, t),
          (v) => call(desFacet: v),
        )
      : null;
  @override
  ListCopyWith<$R, MediaModel, MediaModelCopyWith<$R, MediaModel, MediaModel>>?
  get media => $value.media != null
      ? ListCopyWith(
          $value.media!,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(media: v),
        )
      : null;
  @override
  $R call({
    Object? column = $none,
    Object? id = $none,
    Object? url = $none,
    Object? source = $none,
    Object? publishedDate = $none,
    Object? section = $none,
    Object? subsection = $none,
    Object? byline = $none,
    Object? type = $none,
    Object? title = $none,
    Object? abstract = $none,
    Object? desFacet = $none,
    Object? media = $none,
  }) => $apply(
    FieldCopyWithData({
      if (column != $none) #column: column,
      if (id != $none) #id: id,
      if (url != $none) #url: url,
      if (source != $none) #source: source,
      if (publishedDate != $none) #publishedDate: publishedDate,
      if (section != $none) #section: section,
      if (subsection != $none) #subsection: subsection,
      if (byline != $none) #byline: byline,
      if (type != $none) #type: type,
      if (title != $none) #title: title,
      if (abstract != $none) #abstract: abstract,
      if (desFacet != $none) #desFacet: desFacet,
      if (media != $none) #media: media,
    }),
  );
  @override
  ResultModel $make(CopyWithData data) => ResultModel(
    column: data.get(#column, or: $value.column),
    id: data.get(#id, or: $value.id),
    url: data.get(#url, or: $value.url),
    source: data.get(#source, or: $value.source),
    publishedDate: data.get(#publishedDate, or: $value.publishedDate),
    section: data.get(#section, or: $value.section),
    subsection: data.get(#subsection, or: $value.subsection),
    byline: data.get(#byline, or: $value.byline),
    type: data.get(#type, or: $value.type),
    title: data.get(#title, or: $value.title),
    abstract: data.get(#abstract, or: $value.abstract),
    desFacet: data.get(#desFacet, or: $value.desFacet),
    media: data.get(#media, or: $value.media),
  );

  @override
  ResultModelCopyWith<$R2, ResultModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ResultModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

