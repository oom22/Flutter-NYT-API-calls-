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
      MediaModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ArticleModel';

  static String? _$column(ArticleModel v) => v.column;
  static const Field<ArticleModel, String> _f$column = Field(
    'column',
    _$column,
    opt: true,
  );
  static String _$id(ArticleModel v) => v.id;
  static const Field<ArticleModel, String> _f$id = Field('id', _$id);
  static String? _$url(ArticleModel v) => v.url;
  static const Field<ArticleModel, String> _f$url = Field(
    'url',
    _$url,
    opt: true,
  );
  static String? _$source(ArticleModel v) => v.source;
  static const Field<ArticleModel, String> _f$source = Field(
    'source',
    _$source,
    opt: true,
  );
  static String? _$publishedDate(ArticleModel v) => v.publishedDate;
  static const Field<ArticleModel, String> _f$publishedDate = Field(
    'publishedDate',
    _$publishedDate,
    key: r'published_date',
    opt: true,
  );
  static String? _$section(ArticleModel v) => v.section;
  static const Field<ArticleModel, String> _f$section = Field(
    'section',
    _$section,
    opt: true,
  );
  static String? _$subsection(ArticleModel v) => v.subsection;
  static const Field<ArticleModel, String> _f$subsection = Field(
    'subsection',
    _$subsection,
    opt: true,
  );
  static String? _$byline(ArticleModel v) => v.byline;
  static const Field<ArticleModel, String> _f$byline = Field(
    'byline',
    _$byline,
    opt: true,
  );
  static String? _$type(ArticleModel v) => v.type;
  static const Field<ArticleModel, String> _f$type = Field(
    'type',
    _$type,
    opt: true,
  );
  static String? _$title(ArticleModel v) => v.title;
  static const Field<ArticleModel, String> _f$title = Field(
    'title',
    _$title,
    opt: true,
  );
  static String? _$abstract(ArticleModel v) => v.abstract;
  static const Field<ArticleModel, String> _f$abstract = Field(
    'abstract',
    _$abstract,
    opt: true,
  );
  static List<String>? _$desFacet(ArticleModel v) => v.desFacet;
  static const Field<ArticleModel, List<String>> _f$desFacet = Field(
    'desFacet',
    _$desFacet,
    opt: true,
  );
  static List<MediaModel>? _$media(ArticleModel v) => v.media;
  static const Field<ArticleModel, List<MediaModel>> _f$media = Field(
    'media',
    _$media,
    opt: true,
  );

  @override
  final MappableFields<ArticleModel> fields = const {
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

  static ArticleModel _instantiate(DecodingData data) {
    return ArticleModel(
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
    String? id,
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
      if (id != null) #id: id,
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
  ArticleModel $make(CopyWithData data) => ArticleModel(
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
  ArticleModelCopyWith<$R2, ArticleModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ArticleModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

