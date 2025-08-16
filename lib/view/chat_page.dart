import 'package:architrack/controller/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';


class ChatScreen extends StatelessWidget {
  final String userId;
  final String wsUrl;

  ChatScreen({super.key, required this.userId, required this.wsUrl});

  final TextEditingController _controller = TextEditingController();

  Widget _buildMessage(Map<String, dynamic> message) {
    final isMe = message["isMe"] ?? false;
    Color startColor = isMe ? Colors.yellow.shade300 : Colors.grey.shade300;
    Color endColor = isMe ? Colors.orange.shade200 : Colors.grey.shade100;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [startColor, endColor]),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),
            bottomLeft: isMe ? const Radius.circular(15) : const Radius.circular(0),
            bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(15),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            message["type"] == "text"
                ? Text(message["content"], style: const TextStyle(color: Colors.black))
                : message["type"] == "video"
                    ? VideoWidget(videoPath: message["path"])
                    : message["type"] == "file"
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.insert_drive_file, size: 20),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  message["name"],
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
            const SizedBox(height: 5),
            Text(
              message["time"] ?? "",
              style: const TextStyle(fontSize: 10, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickMedia(ChatController controller) async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any);

    if (result != null) {
      final file = result.files.single;
      String ext = file.extension?.toLowerCase() ?? "";

      if (ext == 'mp4') {
        controller.messages.add({
          "type": "video",
          "path": file.path!,
          "isMe": true,
          "time": DateFormat.Hm().format(DateTime.now()),
        });
      } else {
        controller.messages.add({
          "type": "file",
          "path": file.path!,
          "name": file.name,
          "isMe": true,
          "time": DateFormat.Hm().format(DateTime.now()),
        });
      }

      // TODO: إرسال الملف للسيرفر
    }
  }

  @override
  Widget build(BuildContext context) {
    final ChatController controller = Get.put(ChatController(userId: userId, wsUrl: wsUrl));

    return Scaffold(
      appBar: AppBar(
        title: const Text("المحادثة"),
        backgroundColor: Colors.amber[600],
        elevation: 2,
        leading: const Icon(Icons.chat),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
                  itemCount: controller.messages.length,
                  itemBuilder: (context, index) {
                    return _buildMessage(controller.messages[index]);
                  },
                )),
          ),
          Container(
            color: Colors.grey.shade200,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: () => _pickMedia(controller),
                  color: Colors.amber[600],
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "أدخل رسالتك هنا...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    controller.sendText(_controller.text);
                    _controller.clear();
                  },
                  color: Colors.amber[600],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class VideoWidget extends StatefulWidget {
  final String videoPath;
  const VideoWidget({required this.videoPath, super.key});

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _videoController.value.isInitialized
        ? Column(
            children: [
              AspectRatio(
                aspectRatio: _videoController.value.aspectRatio,
                child: VideoPlayer(_videoController),
              ),
              IconButton(
                icon: Icon(
                  _videoController.value.isPlaying ? Icons.pause : Icons.play_arrow,
                ),
                onPressed: () {
                  setState(() {
                    _videoController.value.isPlaying
                        ? _videoController.pause()
                        : _videoController.play();
                  });
                },
              )
            ],
          )
        : const CircularProgressIndicator();
  }
}
