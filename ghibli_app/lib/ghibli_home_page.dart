import 'package:flutter/material.dart';
import 'ghibli_film.dart';
import 'ghibli_service.dart';
import 'ghibli_detail_page.dart';

class GhibliHomePage extends StatelessWidget {
  final GhibliService service = GhibliService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Studio Ghibli')),
      body: FutureBuilder<List<GhibliFilm>>(
        future: service.fetchFilms(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          
          final films = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: films.length,
            itemBuilder: (context, index) {
              final film = films[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => GhibliDetailPage(film: film),
                  ));
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(film.image, fit: BoxFit.cover, width: double.infinity),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(film.title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}