class Book {
  final String id;
  final String title;
  final String autor;
  final String description;
  final String coverUrl;

  const Book(
    this.coverUrl,
    {
    required this.id, 
    required this.title, 
    required this.autor, 
    required this.description, 
    //required this.coverUrl
    }); // Nueva propiedad para la URL de la portada

    Book.fromJson(String id, Map<String, dynamic> json)
    : this(
      json.containsKey('coverUrl') 
      ? json['coverUrl'] as String 
      : 'assets/images/defaultCover.png',
      id: id,
      title: json['name'] as String,
      autor: json['autor'] as String,
      description: json['summary'] as String,
      //coverUrl: json['coverUrl'],
    );
    toJson(){
      //TODO NO IMPLEMENTADO
      throw UnimplementedError();
    }
}