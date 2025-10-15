// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'artical_model.dart';

class ArticalModelMapper extends ClassMapperBase<ArticalModel> {
  ArticalModelMapper._();

  static ArticalModelMapper? _instance;
  static ArticalModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ArticalModelMapper._());
      MediaModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ArticalModel';

  static String _$id(ArticalModel v) => v.id;
  static const Field<ArticalModel, String> _f$id = Field('id', _$id);
  static String _$url(ArticalModel v) => v.url;
  static const Field<ArticalModel, String> _f$url = Field('url', _$url);
  static String _$source(ArticalModel v) => v.source;
  static const Field<ArticalModel, String> _f$source = Field(
    'source',
    _$source,
  );
  static String _$publishedDate(ArticalModel v) => v.publishedDate;
  static const Field<ArticalModel, String> _f$publishedDate = Field(
    'publishedDate',
    _$publishedDate,
    key: r'published_date',
  );
  static String _$updated(ArticalModel v) => v.updated;
  static const Field<ArticalModel, String> _f$updated = Field(
    'updated',
    _$updated,
  );
  static String? _$section(ArticalModel v) => v.section;
  static const Field<ArticalModel, String> _f$section = Field(
    'section',
    _$section,
    opt: true,
  );
  static String? _$subsection(ArticalModel v) => v.subsection;
  static const Field<ArticalModel, String> _f$subsection = Field(
    'subsection',
    _$subsection,
    opt: true,
  );
  static String _$byline(ArticalModel v) => v.byline;
  static const Field<ArticalModel, String> _f$byline = Field(
    'byline',
    _$byline,
  );
  static String _$type(ArticalModel v) => v.type;
  static const Field<ArticalModel, String> _f$type = Field('type', _$type);
  static String _$title(ArticalModel v) => v.title;
  static const Field<ArticalModel, String> _f$title = Field('title', _$title);
  static String _$abstract(ArticalModel v) => v.abstract;
  static const Field<ArticalModel, String> _f$abstract = Field(
    'abstract',
    _$abstract,
  );
  static List<String>? _$desFacet(ArticalModel v) => v.desFacet;
  static const Field<ArticalModel, List<String>> _f$desFacet = Field(
    'desFacet',
    _$desFacet,
    opt: true,
  );
  static List<MediaModel>? _$media(ArticalModel v) => v.media;
  static const Field<ArticalModel, List<MediaModel>> _f$media = Field(
    'media',
    _$media,
    opt: true,
  );

  @override
  final MappableFields<ArticalModel> fields = const {
    #id: _f$id,
    #url: _f$url,
    #source: _f$source,
    #publishedDate: _f$publishedDate,
    #updated: _f$updated,
    #section: _f$section,
    #subsection: _f$subsection,
    #byline: _f$byline,
    #type: _f$type,
    #title: _f$title,
    #abstract: _f$abstract,
    #desFacet: _f$desFacet,
    #media: _f$media,
  };

  static ArticalModel _instantiate(DecodingData data) {
    return ArticalModel(
      id: data.dec(_f$id),
      url: data.dec(_f$url),
      source: data.dec(_f$source),
      publishedDate: data.dec(_f$publishedDate),
      updated: data.dec(_f$updated),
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

  static ArticalModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ArticalModel>(map);
  }

  static ArticalModel fromJson(String json) {
    return ensureInitialized().decodeJson<ArticalModel>(json);
  }
}

mixin ArticalModelMappable {
  String toJson() {
    return ArticalModelMapper.ensureInitialized().encodeJson<ArticalModel>(
      this as ArticalModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ArticalModelMapper.ensureInitialized().encodeMap<ArticalModel>(
      this as ArticalModel,
    );
  }

  ArticalModelCopyWith<ArticalModel, ArticalModel, ArticalModel> get copyWith =>
      _ArticalModelCopyWithImpl<ArticalModel, ArticalModel>(
        this as ArticalModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ArticalModelMapper.ensureInitialized().stringifyValue(
      this as ArticalModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ArticalModelMapper.ensureInitialized().equalsValue(
      this as ArticalModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ArticalModelMapper.ensureInitialized().hashValue(
      this as ArticalModel,
    );
  }
}

extension ArticalModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ArticalModel, $Out> {
  ArticalModelCopyWith<$R, ArticalModel, $Out> get $asArticalModel =>
      $base.as((v, t, t2) => _ArticalModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ArticalModelCopyWith<$R, $In extends ArticalModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>>? get desFacet;
  ListCopyWith<$R, MediaModel, MediaModelCopyWith<$R, MediaModel, MediaModel>>?
  get media;
  $R call({
    String? id,
    String? url,
    String? source,
    String? publishedDate,
    String? updated,
    String? section,
    String? subsection,
    String? byline,
    String? type,
    String? title,
    String? abstract,
    List<String>? desFacet,
    List<MediaModel>? media,
  });
  ArticalModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ArticalModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ArticalModel, $Out>
    implements ArticalModelCopyWith<$R, ArticalModel, $Out> {
  _ArticalModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ArticalModel> $mapper =
      ArticalModelMapper.ensureInitialized();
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
    String? id,
    String? url,
    String? source,
    String? publishedDate,
    String? updated,
    Object? section = $none,
    Object? subsection = $none,
    String? byline,
    String? type,
    String? title,
    String? abstract,
    Object? desFacet = $none,
    Object? media = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (url != null) #url: url,
      if (source != null) #source: source,
      if (publishedDate != null) #publishedDate: publishedDate,
      if (updated != null) #updated: updated,
      if (section != $none) #section: section,
      if (subsection != $none) #subsection: subsection,
      if (byline != null) #byline: byline,
      if (type != null) #type: type,
      if (title != null) #title: title,
      if (abstract != null) #abstract: abstract,
      if (desFacet != $none) #desFacet: desFacet,
      if (media != $none) #media: media,
    }),
  );
  @override
  ArticalModel $make(CopyWithData data) => ArticalModel(
    id: data.get(#id, or: $value.id),
    url: data.get(#url, or: $value.url),
    source: data.get(#source, or: $value.source),
    publishedDate: data.get(#publishedDate, or: $value.publishedDate),
    updated: data.get(#updated, or: $value.updated),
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
  ArticalModelCopyWith<$R2, ArticalModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ArticalModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

