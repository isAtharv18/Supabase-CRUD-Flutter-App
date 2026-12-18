
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:post_fetch_data/Bloc/get_post_bloc.dart';
import 'package:post_fetch_data/Bloc/get_post_event.dart';
import 'package:post_fetch_data/Bloc/get_post_state.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {

  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final userIdController = TextEditingController();
  final idController = TextEditingController();
  final updateId = TextEditingController();
  final updatedTitle = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    userIdController.dispose();
    idController.dispose();
    updateId.dispose();
    updatedTitle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Supabase CRUD"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // TITLE
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            // BODY
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(
                labelText: "Body",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            // USER ID
            TextField(
              controller: userIdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "User ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            //Deleted Id
            TextField(
              controller: idController,
              decoration: const InputDecoration(
                labelText: "Enter Deleting Id",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            //Updated Id
            TextField(
              controller: updateId,
              decoration: const InputDecoration(
                labelText: "Enter Updating Id",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            //Updated Title
            TextField(
              controller: updatedTitle,
              decoration: const InputDecoration(
                labelText: "Enter Updating Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                // POST BUTTON
                ElevatedButton(
                  onPressed: () {
                    final userId = int.tryParse(userIdController.text);

                    if (titleController.text.trim().isEmpty ||
                        bodyController.text.trim().isEmpty ||
                        userId == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Enter valid details"),
                        ),
                      );
                      return;
                    }

                    context.read<GetPostBloc>().add(
                      PostDataEvent(
                        title: titleController.text.trim(),
                        body: bodyController.text.trim(),
                        userId: userId,
                      ),
                    );
                  },
                  child: const Text("POST DATA"),
                ),

                const SizedBox(width: 10),

                // GET BUTTON
                ElevatedButton(
                  onPressed: () {
                    context.read<GetPostBloc>().add(GetDataEvent());
                  },
                  child: const Text("GET DATA"),
                ),

                const SizedBox(width: 20),

                //Delet Button
                ElevatedButton(
                  onPressed: () {
                    context.read<GetPostBloc>().add(DeletedDataEvent(id: int.parse(idController.text)));
                  },
                  child: const Text("Delet Data"),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    context.read<GetPostBloc>().add(UpdateDataEvent(id: int.parse(updateId.text), title: updatedTitle.text));
                  },
                  child: const Text("Updated Data"),
                ),

                const SizedBox(height: 20),

              ],
            ),

            const Divider(),

            const Text(
              "All Posts",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // DISPLAY DATA
            Expanded(
              child: BlocBuilder<GetPostBloc, GetPostState>(
                builder: (context, state) {

                  if (state.status == PostStatus.loading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (state.status == PostStatus.error) {
                    return Center(
                      child: Text(
                        state.errorMessage ?? "Something went wrong",
                      ),
                    );
                  }

                  if (state.model.isEmpty) {
                    return const Center(
                      child: Text("No Posts Found"),
                    );
                  }

                  return ListView.builder(
                    itemCount: state.model.length,
                    itemBuilder: (context, index) {

                      final post = state.model[index];

                      return Card(
                        child: ListTile(
                          title: Text(post.title ?? ""),
                          subtitle: Text(post.body ?? ""),
                          trailing: Text("ID: ${post.id ?? ''}"),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

