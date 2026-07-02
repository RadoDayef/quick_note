import 'package:flutter/material.dart';

class NoteModel {
  Color color;
  String title;
  String content;
  DateTime createdAt;

  NoteModel({required this.color, required this.title, required this.content, required this.createdAt});

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(color: json["color"], title: json["title"], content: json["content"], createdAt: DateTime.parse(json["createdAt"]));
  }

  Map<String, dynamic> toJson() {
    return {"color": color, "title": title, "content": content, "createdAt": createdAt.toIso8601String()};
  }
}
