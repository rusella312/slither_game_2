import 'package:flutter/material.dart';
import 'package:slither_game/services/audio_service.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({Key? key}) : super(key: key);

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  final _audio = AudioService();

  @override
  void initState() {
    super.initState();
    // Música de fondo para el menú / pantallas no jugables
    _audio.playMenuMusic();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo
          Container(color: Colors.black),
          // Botones centrados
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'SLITHER GAME',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/game',
                      arguments: {'multiplayer': false},
                    );
                  },
                  child: const Text('Modo Solo', style: TextStyle(fontSize: 18)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                    backgroundColor: const Color(0xFF0088ff),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/multiplayer');
                  },
                  child: const Text('Multijugador', style: TextStyle(fontSize: 18)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                    backgroundColor: const Color(0xFFFF6B6B),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/skin_shop');
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🎨 ', style: TextStyle(fontSize: 20)),
                      Text('Tienda de Skins', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Usa el joystick para moverte',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

