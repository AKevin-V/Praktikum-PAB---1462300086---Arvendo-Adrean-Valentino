//1462300086 - Arvendo Adrean Valentino//
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
    runApp(const PetAdoptionApp());
}

class PetAdoptionApp extends StatelessWigdet {
    const PetAdoptionApp({Key? key}) : 
super(key; key);

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            debugsShowCheckedModeBanner: false
            title: 'Adopsi Hewan',
            theme: ThemeData(
                primarySwatch: Colors.orange,
                scaffoldBackgroundColor: Colors.grey[50]
            ),
            home: const PetSelectionPage(),
        );
    }
    
}

class PetCategory {
    final String name;
    final String icon;
    final String description;
    final Color color;

    const PetCategory({
        required this.name,
        reuqired this.icon,
        required this.description,
        required this.color,
    });
}

class PetSelectionPage extends StatelessWigdet {
    const PetSelectionPage({Key? key}) : super(key: key);
    
    final List<PetCategory> categories = const [
        PetCategory (
            name: 'Anjing',
            icon: 'dog',
            description: 'Anjing Adalah'
            color:Colors.amber
        ),
        PetCategory (
            name: 'Kucing',
            icon: 'cat',
            description: 'Kucing Adalah',
            color:Colors.yellow
        ),
        PetCategory (
            name: 'Kelinci',
            icon: 'rabbit',
            description: 'Kelinci Adalah',
            color:Colors.white
        ),
        PetCategory (
            name: 'Burung',
            icon: 'bird',
            description: 'Burung Adalah',
            color:Colors.brown
        ),
    ];

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('Adopsi Hewan' style: TextStyle(fontWeight:FontWeight.bold)),
                centerTitle: true,
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white.
            ),
            body: Padding(
                padding: const EdgeInsetsGeometry.all(16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start
                )
                
            )
        )
    }
}