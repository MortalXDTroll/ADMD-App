import 'dart:math';
import 'package:dio/dio.dart';
import '../models/todo.dart';

class TodoRepository {
  final Dio _dio;
  static const _url = 'https://jsonplaceholder.typicode.com/todos';

  TodoRepository([Dio? dio]) : _dio = dio ?? Dio();

  Future<T> _withRetry<T>(Future<T> Function() op) async {
    for (var i = 0;; i++) {
      try {
        return await op();
      } catch (e) {
        if (i == 4) rethrow;
        final b = 400 * (1 << i);
        final delay = b + Random().nextInt(b);
        await Future.delayed(Duration(milliseconds: delay));
      }
    }
  }

  Future<List<Todo>> fetchTodos() async {
    return _withRetry(() async {
      final res = await _dio.get(_url);
      final raw = res.data as List<dynamic>;
      return raw.map((j) => Todo.fromJson(j as Map<String, dynamic>)).toList();
    });
  }
}