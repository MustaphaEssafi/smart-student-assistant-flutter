import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart'; // ✅ ضروري هذا السطر
import '../models/chat_message.dart';

part 'chat_client.g.dart';

@RestApi(baseUrl: "https://api.openai.com/v1")
abstract class ChatClient {
  factory ChatClient(Dio dio, {String baseUrl}) = _ChatClient;

  @POST("/chat/completions")
  Future<ChatResponse> sendMessage(@Body() Map<String, dynamic> body);
}

@JsonSerializable()
class ChatResponse {
  final List<Choice> choices;

  ChatResponse({required this.choices});

  factory ChatResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ChatResponseToJson(this);
}

@JsonSerializable()
class Choice {
  final ChatMessage message;

  Choice({required this.message});

  factory Choice.fromJson(Map<String, dynamic> json) =>
      _$ChoiceFromJson(json);
  Map<String, dynamic> toJson() => _$ChoiceToJson(this);
}
