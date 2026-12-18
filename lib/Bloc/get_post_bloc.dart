import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_fetch_data/Bloc/get_post_event.dart';
import 'package:post_fetch_data/Bloc/get_post_state.dart';
import 'package:post_fetch_data/Data/repository.dart';

class GetPostBloc extends Bloc<GetPostEvent , GetPostState>{
  final Repository repository;
  GetPostBloc({required this.repository}) : super ((GetPostState(model: List.empty(), status: PostStatus.initial, errorMessage: ""))){
    on<PostDataEvent>((event , emit) async{
      try{
      //  emit(GetPostState(model: List.empty(), status: PostStatus.loading, errorMessage: ""));
        final dataPosted = await repository.postData(event.title, event.body, event.userId);
     //   emit(GetPostState(model: List.empty(), status: PostStatus.success, errorMessage: "Data Posted Successfully"));
      } catch (e){
        emit(GetPostState(model: List.empty(), status: PostStatus.error, errorMessage: "Error : $e"));
      }
    });
    on<GetDataEvent>((event , emit) async{
      try{
      emit(GetPostState(model: List.empty(), status: PostStatus.loading, errorMessage: ""));
      final dataFetched = await repository.getData();
      emit(GetPostState(model: dataFetched, status: PostStatus.success, errorMessage: ""));
      } catch (e) {
        emit(GetPostState(model: List.empty(), status: PostStatus.error, errorMessage: ""));
      }
    });

    on<DeletedDataEvent>((event , emit) async{
      try{
        emit(GetPostState(model: List.empty(), status: PostStatus.loading, errorMessage: ""));
        final  data = await repository.deletedData(event.id);
        final dataDeleted = await repository.getData();
        emit(GetPostState(model: dataDeleted ,status: PostStatus.success, errorMessage: ""));
      } catch (e){
        throw Exception("Error : $e");
      }
    });

    on<UpdateDataEvent>((event , emit) async{
      try{
        emit(GetPostState(status: PostStatus.loading, errorMessage: ""));
        final data = await repository.updateData(event.id, event.title);
        final updatedData = await repository.getData();
        emit(GetPostState( model: updatedData,status: PostStatus.success, errorMessage: ""));
      } catch (e){
        emit(GetPostState(status: PostStatus.error, errorMessage: "Error : $e"));
      }
    });
  }
}