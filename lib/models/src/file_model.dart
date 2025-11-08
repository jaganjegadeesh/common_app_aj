class FileModel {
  String name;
  String url;
  int size;
  String extension;
  String mimeType;
  FileModel({
    required this.name,
    required this.url,
    required this.size,
    required this.extension,
    required this.mimeType,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'url': url,
      'size': size,
      'extension': extension,
      'mimeType': mimeType,
    };
  }

  factory FileModel.fromMap(Map<String, dynamic> map) {
    return FileModel(
      name: map['name'] as String,
      url: map['url'] as String,
      size: map['size'] as int,
      extension: map['extension'] as String,
      mimeType: map['mimeType'] as String,
    );
  }
}
