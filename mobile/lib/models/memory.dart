class Memory {

  final int id;
  final String content;


  Memory({
    required this.id,
    required this.content,
  });


  factory Memory.fromJson(Map<String,dynamic> json){

    return Memory(

      id: json["id"],

      content: json["content"],

    );

  }

}