import 'package:catalogo_app/model/movie.dart';
import 'package:catalogo_app/provider/movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



class AddPage extends ConsumerStatefulWidget {
  const AddPage({super.key});

  @override
  ConsumerState<AddPage> createState() => _AddPageState();
}

class _AddPageState extends ConsumerState<AddPage> {
    final _formKey = GlobalKey<FormState>();
    final _titleController = TextEditingController();
    
  @override
  Widget build(BuildContext context) {
    
      final notifier = ref.read(movieProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Filme')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titulo'),
                validator: (value) {
                if (value!.isEmpty) {
                  return 'Insira um título';
                }
              },
              ),
              
              const SizedBox(height: 24),
              ElevatedButton(
                child: const Text('Salvar'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newMovie = Movie(
                      title: _titleController.text,
                    );
                    notifier.addMovie(newMovie);
                    Navigator.pop(context);
                    SnackBar(
                      content: Text('Filme adicionado'),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

