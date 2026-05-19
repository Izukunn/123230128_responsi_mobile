import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_123230128/api/api_service.dart';
import 'package:responsi_123230128/models/library_game.dart';

class DetailPage extends StatefulWidget {
  final int gameId;

  const DetailPage({super.key, required this.gameId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Map<String, dynamic>? gameDetail;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    try {
      final data = await ApiService.getGameDetail(widget.gameId);
      setState(() {
        gameDetail = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail'),
        backgroundColor: Colors.redAccent,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : gameDetail == null
          ? const Center(child: Text('Gagal memuat data'))
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    gameDetail!['thumbnail'],
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${gameDetail!['genre']}, ${gameDetail!['platform']}',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.amber,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          gameDetail!['title'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          'Tanggal rilis: ${gameDetail!['release_date']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Publisher: ${gameDetail!['publisher']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Developer: ${gameDetail!['developer']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            final box = Hive.box<LibraryGame>('libraries');

                            final newLibrary = LibraryGame(
                              id: gameDetail!['id'],
                              name: gameDetail!['title'],
                              thumbnail: gameDetail!['thumbnail'],
                              genre: gameDetail!['genre'],
                              platform: gameDetail!['platform'],
                            );

                            box.add(newLibrary);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Berhasil ditambahkan ke perpustakaan!',
                                ),
                              ),
                            );
                          },
                          child: Text('Beli game'),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Deskripsi game: ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          gameDetail!['short_description']?.replaceAll(
                                RegExp(r'<[^>]*>|&[^;]+;'),
                                '',
                              ) ??
                              'Tidak ada deskripsi',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
