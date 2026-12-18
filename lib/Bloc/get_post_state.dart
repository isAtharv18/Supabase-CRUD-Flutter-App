import 'package:equatable/equatable.dart';

import '../Data/model.dart';

enum PostStatus{
  initial ,
  loading ,
  success ,
  error ,
}

class GetPostState extends Equatable{
  final PostStatus status;
  final List<Model> model;
  final String? errorMessage;
  const GetPostState({this.model = const [], required this.status , required this.errorMessage});

  @override
  // TODO: implement props
  List<Object?> get props => [model , status , errorMessage];
}