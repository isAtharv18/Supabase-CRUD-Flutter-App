abstract class GetPostEvent {}

class PostDataEvent extends GetPostEvent{
  final String title;
  final String body;
  final int userId;
  PostDataEvent({required this.title , required this.body , required this.userId});
}

class GetDataEvent extends GetPostEvent{}

class DeletedDataEvent extends GetDataEvent{
  final int id;
  DeletedDataEvent({required this.id});
}

class UpdateDataEvent extends GetDataEvent{
  final int id;
  final String title;
  UpdateDataEvent({required this.id , required this.title});
}