import 'package:flutter/material.dart';

//page de détails pour une émission de streaming

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream; 
  final String ChaineRadio;

  AlbumStreaming({
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Barre d'application avec image de fond
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                NomStream,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3,
                      color: Colors.black45,
                    ),
                  ],
                ),
              ),
              background: Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          
          // Contenu de la page
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Informations sur la chaîne avec le widget Card
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.radio, color: Colors.amber, size: 30),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Chaîne Radio',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                ChaineRadio,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Titre de la section des diffusions
                  Text(
                    'Diffusions récentes',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Liste des diffusions
                  ...List.generate(5, (index) {
                    return _buildDiffusionItem(index);
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget pour afficher une ligne de diffusion
  Widget _buildDiffusionItem(int index) {
    // Génération de dates aléatoires pour l'exemple
    List<String> dates = [
      '19 Déc 2025 - 14:00',
      '18 Déc 2025 - 15:30',
      '17 Déc 2025 - 10:00',
      '16 Déc 2025 - 18:45',
      '15 Déc 2025 - 12:15',
    ];
    
    List<String> durees = ['45 min', '60 min', '30 min', '90 min', '50 min'];

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.amber,
          child: Icon(Icons.play_arrow, color: Colors.white),
        ),
        title: Text(
          'Diffusion ${index + 1}',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${dates[index]} • Durée: ${durees[index]}',
          style: TextStyle(fontSize: 12),
        ),
        trailing: IconButton(
          icon: Icon(Icons.volume_up, color: Colors.amber),
          onPressed: () {
            // Action de lecture (à implémenter)
          },
        ),
      ),
    );
  }
}
