import 'package:equatable/equatable.dart';

class Notes extends Equatable {
  final String id;
  final String title;
  final String content;

  const Notes({required this.id, required this.title, required this.content});

  @override
  List<Object> get props => [id, title, content];
}
