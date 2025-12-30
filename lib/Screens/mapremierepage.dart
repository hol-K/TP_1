import 'package:flutter/material.dart';
import 'package:act_1/Screens/albumstreaming.dart'; 
import 'package:responsive_grid/responsive_grid.dart';
//importation du package responsive_grid

class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePage();
}
//creation de la classe MapremierePage qui etend StatefulWidget

class _MapremierePage extends State <MapremierePage> {
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vos émissions en streaming',
            style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Icon(Icons.search),
        actions: [
          IconButton(icon: Icon(Icons.list), onPressed: () {})
        ],
        backgroundColor: Colors.amber,
      ),
      //Barre de navigation en bas de l'écran
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
     body: Center(
      child: partieGrilleImage(),
     ),
    );
      }
  }

// création de la classe IdentificationStreaming qui etend StatelessWidget
// widget réutilisable qui affiche une carte d'émission de streaming

class IdentificationStreaming extends StatelessWidget {
  final String tagStream; // étiquette unique pour la transition Hero
  final String imageStream; // chemin de l'image
  final String NomStream; // nom de l'émission
  final String ChaineRadio; // nom de la chaîne

  const IdentificationStreaming({super.key, 
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        // Ombre pour effet de relief
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15), // Coins arrondis
        child: GestureDetector(
          // Détection du tap pour naviguer vers la page de détails
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  NomStream: NomStream,
                  ChaineRadio: ChaineRadio,
                ),
              ),
            );
          },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Hero(
                        tag: tagStream, 
                        child: Image.asset(
                          imageStream,
                          fit: BoxFit.cover,
                          height: 150,
                        ),
                      ),
    
                      //conteneur pour le nom et la chaîne
                      Container(
                        color: Colors.white,
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              NomStream,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              ChaineRadio,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ),
        );
      }
    }

// création de la grille responsive des émissions 
class partieGrilleImage extends StatelessWidget{
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 150, 
      minSpacing: 10,
      children: [
        // liste des émissions de streaming
        IdentificationStreaming(
          tagStream: 'stream1',
          imageStream: 'assets/images/quedesnews.jpeg',
          NomStream: 'Que des News',
          ChaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'stream2',
          imageStream: 'assets/images/tendances.jpeg',
          NomStream: 'Tendances Mode',
          ChaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'stream3',
          imageStream: 'assets/images/enquetes.jpeg',
          NomStream: 'Enquêtes Criminielles',
          ChaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'stream4',
          imageStream: 'assets/images/match.jpeg',
          NomStream: 'Match de Foot',
          ChaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'stream5',
          imageStream: 'assets/images/meteo.jpeg',
          NomStream: 'Streaming Météo',
          ChaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'stream6',
          imageStream: 'assets/images/documentaires.jpeg',
          NomStream: 'Documentaires',
          ChaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}

