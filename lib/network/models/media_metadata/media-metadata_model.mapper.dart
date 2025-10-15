// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'media-metadata_model.dart';

class MediaMetadataModelMapper extends ClassMapperBase<MediaMetadataModel> {
  MediaMetadataModelMapper._();

  static MediaMetadataModelMapper? _instance;
  static MediaMetadataModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MediaMetadataModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'MediaMetadataModel';

  static String _$url(MediaMetadataModel v) => v.url;
  static const Field<MediaMetadataModel, String> _f$url = Field('url', _$url);
  static String _$format(MediaMetadataModel v) => v.format;
  static const Field<MediaMetadataModel, String> _f$format = Field(
    'format',
    _$format,
  );
  static String _$height(MediaMetadataModel v) => v.height;
  static const Field<MediaMetadataModel, String> _f$height = Field(
    'height',
    _$height,
  );
  static String _$width(MediaMetadataModel v) => v.width;
  static const Field<MediaMetadataModel, String> _f$width = Field(
    'width',
    _$width,
  );

  @override
  final MappableFields<MediaMetadataModel> fields = const {
    #url: _f$url,
    #format: _f$format,
    #height: _f$height,
    #width: _f$width,
  };

  static MediaMetadataModel _instantiate(DecodingData data) {
    return MediaMetadataModel(
      url: data.dec(_f$url),
      format: data.dec(_f$format),
      height: data.dec(_f$height),
      width: data.dec(_f$width),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static MediaMetadataModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MediaMetadataModel>(map);
  }

  static MediaMetadataModel fromJson(String json) {
    return ensureInitialized().decodeJson<MediaMetadataModel>(json);
  }
}

mixin MediaMetadataModelMappable {
  String toJson() {
    return MediaMetadataModelMapper.ensureInitialized()
        .encodeJson<MediaMetadataModel>(this as MediaMetadataModel);
  }

  Map<String, dynamic> toMap() {
    return MediaMetadataModelMapper.ensureInitialized()
        .encodeMap<MediaMetadataModel>(this as MediaMetadataModel);
  }

  MediaMetadataModelCopyWith<
    MediaMetadataModel,
    MediaMetadataModel,
    MediaMetadataModel
  >
  get copyWith =>
      _MediaMetadataModelCopyWithImpl<MediaMetadataModel, MediaMetadataModel>(
        this as MediaMetadataModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return MediaMetadataModelMapper.ensureInitialized().stringifyValue(
      this as MediaMetadataModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return MediaMetadataModelMapper.ensureInitialized().equalsValue(
      this as MediaMetadataModel,
      other,
    );
  }

  @override
  int get hashCode {
    return MediaMetadataModelMapper.ensureInitialized().hashValue(
      this as MediaMetadataModel,
    );
  }
}

extension MediaMetadataModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, MediaMetadataModel, $Out> {
  MediaMetadataModelCopyWith<$R, MediaMetadataModel, $Out>
  get $asMediaMetadataModel => $base.as(
    (v, t, t2) => _MediaMetadataModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class MediaMetadataModelCopyWith<
  $R,
  $In extends MediaMetadataModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? url, String? format, String? height, String? width});
  MediaMetadataModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _MediaMetadataModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, MediaMetadataModel, $Out>
    implements MediaMetadataModelCopyWith<$R, MediaMetadataModel, $Out> {
  _MediaMetadataModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<MediaMetadataModel> $mapper =
      MediaMetadataModelMapper.ensureInitialized();
  @override
  $R call({String? url, String? format, String? height, String? width}) =>
      $apply(
        FieldCopyWithData({
          if (url != null) #url: url,
          if (format != null) #format: format,
          if (height != null) #height: height,
          if (width != null) #width: width,
        }),
      );
  @override
  MediaMetadataModel $make(CopyWithData data) => MediaMetadataModel(
    url: data.get(#url, or: $value.url),
    format: data.get(#format, or: $value.format),
    height: data.get(#height, or: $value.height),
    width: data.get(#width, or: $value.width),
  );

  @override
  MediaMetadataModelCopyWith<$R2, MediaMetadataModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _MediaMetadataModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

