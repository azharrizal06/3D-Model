import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:path_provider/path_provider.dart';

class Room3d extends StatefulWidget {
  const Room3d({super.key, required this.image});

  final String image;

  @override
  State<Room3d> createState() => _Room3dState();
}

class _Room3dState extends State<Room3d> {
  String? localModelPath;
  Future<String> loadLocalModel() async {
    final byteData = await rootBundle.load('assets/${widget.image}');

    final file = File(
      '${(await getTemporaryDirectory()).path}/${widget.image}',
    );
    await file.writeAsBytes(byteData.buffer.asUint8List());

    return file.path;
  }

  @override
  void initState() {
    super.initState();
    loadLocalModel().then((path) {
      setState(() {
        localModelPath = path;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Center(
          child: Text(
            "Showroom",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Scaffold(
        body: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/bg.png', // Ganti dengan path ke gambar kamu
                fit: BoxFit.cover, // Agar gambar memenuhi seluruh layar
              ),
            ),

            // ModelViewer di atas background
            Center(
              child:
                  localModelPath == null
                      ? CircularProgressIndicator()
                      : ModelViewer(
                        src: 'file://$localModelPath',
                        alt: "3D model from assets",
                        autoRotate: true,
                        cameraControls: true,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
