import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atividade 3 - HTTP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HttpDemoScreen(),
    );
  }
}

class HttpDemoScreen extends StatefulWidget {
  const HttpDemoScreen({super.key});

  @override
  State<HttpDemoScreen> createState() => _HttpDemoScreenState();
}

class _HttpDemoScreenState extends State<HttpDemoScreen> {
  String _result = "Os resultados aparecerão aqui";
  bool _isLoading = false;
  
  final String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  void _setLoading(bool loading) {
    setState(() {
      _isLoading = loading;
    });
  }

  void _updateResult(String result) {
    setState(() {
      _result = result;
    });
  }

  Future<void> fetchSinglePost() async {
    _setLoading(true);
    try {
      final response = await http.get(Uri.parse('$_baseUrl/1'));
      if (response.statusCode == 200) {
        _updateResult('GET Único (Status ${response.statusCode}):\n\n${response.body}');
      } else {
        _updateResult('Erro no GET Único: Status ${response.statusCode}');
      }
    } catch (e) {
      _updateResult('Erro: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> fetchListPosts() async {
    _setLoading(true);
    try {
      final response = await http.get(Uri.parse('$_baseUrl?_limit=3'));
      if (response.statusCode == 200) {
        _updateResult('GET Lista (Status ${response.statusCode}):\n\n${response.body}');
      } else {
        _updateResult('Erro no GET Lista: Status ${response.statusCode}');
      }
    } catch (e) {
      _updateResult('Erro: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createPost() async {
    _setLoading(true);
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'title': 'Meu Novo Post', 'body': 'Conteúdo do post', 'userId': 1}),
      );
      if (response.statusCode == 201) {
        _updateResult('POST (Status ${response.statusCode}):\n\n${response.body}');
      } else {
        _updateResult('Erro no POST: Status ${response.statusCode}');
      }
    } catch (e) {
      _updateResult('Erro: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updatePost() async {
    _setLoading(true);
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/1'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'id': 1, 'title': 'Título Atualizado', 'body': 'Conteúdo alterado', 'userId': 1}),
      );
      if (response.statusCode == 200) {
        _updateResult('PUT (Status ${response.statusCode}):\n\n${response.body}');
      } else {
        _updateResult('Erro no PUT: Status ${response.statusCode}');
      }
    } catch (e) {
      _updateResult('Erro: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deletePost() async {
    _setLoading(true);
    try {
      final response = await http.delete(Uri.parse('$_baseUrl/1'));
      if (response.statusCode == 200) {
        _updateResult('DELETE (Status ${response.statusCode}):\n\nRecurso deletado com sucesso.\nResposta do servidor: ${response.body}');
      } else {
        _updateResult('Erro no DELETE: Status ${response.statusCode}');
      }
    } catch (e) {
      _updateResult('Erro: $e');
    } finally {
      _setLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade 3 - HTTP JSONPlaceholder'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isLoading ? null : fetchSinglePost, 
                  child: const Text('GET')
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : fetchListPosts, 
                  child: const Text('GET (Lista)')
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : createPost, 
                  child: const Text('POST')
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : updatePost, 
                  child: const Text('PUT')
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : deletePost, 
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.red,
                  ),
                  child: const Text('DELETE')
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_isLoading) const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _result,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
