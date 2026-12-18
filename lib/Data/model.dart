class Model {

  final int? id;
  final String? title;
  final String? body;
  final int? userId;
  final String? createdAt;

  Model({
    required this.id , required this.title , required this.body ,
    required this.userId , required this.createdAt ,
  });

  Model.fromJson(Map<String , dynamic > json)
      : id = json['id'],
        title = json['title'],
        body = json['body'],
        userId = json['userId'],
        createdAt = json['createdAt'];

  Map<String , dynamic> toJson(){
    return {
      "id" : id,
      "title" : title,
      "body" : body,
      "user_id" : userId,
      "created_at" : createdAt,
    };
  }

}

