import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:post_fetch_data/Data/service.dart';
import 'package:post_fetch_data/Data/repository.dart';
import 'package:post_fetch_data/Bloc/get_post_bloc.dart';

import 'Bloc/get_post_event.dart';
import 'Ui/post_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");
  runApp(

    RepositoryProvider(
      create: (context) => Repository(
        service: Service(),
      ),
      child: BlocProvider(
        create: (context) => GetPostBloc(
          repository: context.read<Repository>(),
        )..add(GetDataEvent()),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PostScreen(),
    );
  }
}
