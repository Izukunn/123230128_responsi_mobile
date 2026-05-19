import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_123230128/models/library_game.dart';
import 'package:responsi_123230128/screen/detail_page.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        backgroundColor: Colors.redAccent,
      ),
      // ValueListenableBuilder akan mendengarkan perubahan data Hive secara real-time
      body: ValueListenableBuilder(
        valueListenable: Hive.box<LibraryGame>('libraries').listenable(),
        builder: (context, box, child) {
          if (box.isEmpty) {
            return const Center(child: Text('Belum ada game di perpustakaan.'));
          }
          
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final libraryGame = box.getAt(index);

              if (libraryGame == null) return const SizedBox.shrink();

              return ListTile(
                leading: Image.network(libraryGame.thumbnail, width: 50, fit: BoxFit.cover),
                title: Text(libraryGame.name),
                subtitle: Text('${libraryGame.genre}, ${libraryGame.platform}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    box.deleteAt(index);
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(gameId: libraryGame.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}