
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  final List<Map<String, dynamic>> animalsList = [
    {
      'name': 'Lion',
      'type': 'Mammal',
      'feature': [
        'Carnivore',
        'Big Cat',
        'Savannah Dweller',
        'Roars',
        'Golden-brown coat',
        'Social animal (pride)',
        'Male has a mane',
        'Apex predator',
        'Powerful build',
        'Nocturnal hunter'
      ],
      'image': 'https://pngimg.com/uploads/lion/lion_PNG566.png',
    },
    {
      'name': 'Penguin',
      'type': 'Bird',
      'feature': [
        'Flightless',
        'Aquatic',
        'Cold Climate',
        'Waddles',
        'Black and white plumage',
        'Excellent swimmer',
        'Eats fish and krill',
        'Huddles for warmth',
        'Found in Antarctica',
        'Lays eggs'
      ],
      'image': 'https://pngimg.com/uploads/penguin/pinguin_PNG14.png',
    },
    {
      'name': 'Elephant',
      'type': 'Mammal',
      'feature': [
        'Herbivore',
        'Large ears',
        'Long trunk',
        'Thick grey skin',
        'Tusks (ivory)',
        'Social and intelligent',
        'Long lifespan',
        'Known for memory',
        'Keystone species',
        'Migratory patterns'
      ],
      'image': 'https://pngimg.com/uploads/elephants/elephants_PNG18753.png',
    },
    {
      'name': 'Kangaroo',
      'type': 'Mammal',
      'feature': [
        'Marsupial',
        'Herbivore',
        'Large hind legs',
        'Powerful tail',
        'Hops to move',
        'Found in Australia',
        'Carries young in a pouch (joey)',
        'Boxers of the animal kingdom',
        'Can swim',
        'Alert sense of hearing'
      ],
      'image': 'https://pngimg.com/uploads/kangaroo/kangaroo_PNG10.png',
    },
    {
      'name': 'Dolphin',
      'type': 'Mammal',
      'feature': [
        'Aquatic',
        'Intelligent',
        'Social (pod)',
        'Echolocation',
        'Streamlined body',
        'Carnivore',
        'Playful behavior',
        'Communicates with clicks and whistles',
        'Smooth skin',
        'Breathes air'
      ],
      'image': 'https://pngimg.com/uploads/dolphin/dolphin_PNG9114.png',
    },
    {
      'name': 'Tiger',
      'type': 'Mammal',
      'feature': [
        'Carnivore',
        'Solitary hunter',
        'Striped coat',
        'Powerful build',
        'Apex predator',
        'Excellent swimmer',
        'Territorial',
        'Silent stalker',
        'Endangered species',
        'Variety of habitats (forests, grasslands)'
      ],
      'image': 'https://pngimg.com/uploads/tiger/tiger_PNG539.png',
    },
    {
      'name': 'Eagle',
      'type': 'Bird',
      'feature': [
        'Predatory bird',
        'Sharp talons',
        'Keen eyesight',
        'Large wingspan',
        'Builds nests (eyries)',
        'Known for soaring flight',
        'Apex predator',
        'Symbol of power and freedom',
        'Variety of habitats',
        'Eats fish and small mammals'
      ],
      'image': 'https://pngimg.com/uploads/eagle/eagle_PNG1211.png',
    },
    {
      'name': 'Snake',
      'type': 'Reptile',
      'feature': [
        'Scaly skin',
        'No legs',
        'Carnivore',
        'Sheds skin',
        'Forked tongue',
        'Variety of venomous and non-venomous species',
        'Uses heat pits to find prey',
        'Can swallow large prey whole',
        'Burrows and climbs',
        'Cold-blooded'
      ],
      'image': 'https://pngimg.com/uploads/snake/snake_PNG4052.png',
    },
    {
      'name': 'Shark',
      'type': 'Fish',
      'feature': [
        'Cartilaginous skeleton',
        'Powerful jaws',
        'Multiple rows of teeth',
        'Apex predator',
        'Excellent sense of smell',
        'Streamlined body',
        'Carnivore',
        'Cold-blooded',
        'Continuous swimming to breathe',
        'Lives in all oceans'
      ],
      'image': 'https://pngimg.com/uploads/shark/shark_PNG96509.png',
    },
    {
      'name': 'Owl',
      'type': 'Bird',
      'feature': [
        'Nocturnal predator',
        'Rotates head 270 degrees',
        'Silent flight',
        'Excellent hearing',
        'Large, forward-facing eyes',
        'Carnivore (eats rodents)',
        'Feathers for camouflage',
        'Hooots to communicate',
        'Builds nests in trees and cavities',
        'Pellet regurgitation'
      ],
      'image': 'https://pngimg.com/uploads/owl/owl_PNG2.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Animal ID App'),
        ),
        body: ListView(
          children: animalsList.map((data) {
            List featureAnimals = data['feature'];
            return Card(
              margin: EdgeInsets.only(
                bottom: 16,
                left: 16,
                right: 16
              ),
              color: Color(0xFFDDF4E7),
              child: Container(
                margin: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row( children: [
                        CircleAvatar(
                          backgroundImage: Image.network(data['image']).image,
                        ),
                        Container(
                          padding: EdgeInsets.only(
                            left: 12
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Name: ${data['name']}'),
                              Text('Type: ${data['type']}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: Color(0xFFDDF4E7),
                      height: 12
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: featureAnimals.map((feature) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF124170),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          margin: EdgeInsets.only(
                            right: 12
                          ),
                          padding: EdgeInsets.all(6),
                          child: Text(
                            feature,
                            style: TextStyle(
                              color: Color(0xFFDDF4E7)
                            ),
                          )
                        );
                      }).toList()),
                    )
                ]),
              )
            );
          }).toList()
        )
      )
    );
  }
}