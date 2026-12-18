import 'package:post_fetch_data/Data/model.dart';
import 'package:post_fetch_data/Data/service.dart';

class Repository {
  final Service service;
  Repository({required this.service});

  Future<void> postData(String title ,  String body , int userId) async{
    final data = await service.postData(title, body, userId);
  }

  Future<List<Model>> getData() async{
    final data = await service.getData();
    return data;
  }

  Future<void> deletedData(int id) async{
    final data = await service.deletedData(id);
  }

  Future<void> updateData(int id , String title) async {
    final data = await service.updateData(id, title);
  }
}
