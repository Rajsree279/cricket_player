import 'package:flutter/material.dart';
import 'player.dart';
import 'player_form.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Player> players = [
    Player(name: 'Virat Kohli', role: 'Batter', age: 36),
    Player(name: 'Shakib Al Hasan', role: 'All-Rounder', age: 38),
    Player(name: 'Bumrah', role: 'Bowler', age: 35),
  ];

  void _addPlayer(Player player) {
    setState(() {
      players.add(player);
    });
  }

  void _deletePlayer(int index) {
    setState(() {
      players.removeAt(index);
    });
  }

  void _goToAddPlayerForm() async {
    final newPlayer = await Navigator.push<Player>(
      context,
      MaterialPageRoute(builder: (_) => const PlayerForm()),
    );

    if (newPlayer != null) {
      _addPlayer(newPlayer);
    }
  }

  // UPDATE FUNCTION (simple placeholder)
  void _updatePlayer(int index) async {
    final updatedPlayer = await Navigator.push<Player>(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerForm(player: players[index]),
      ),
    );

    if (updatedPlayer != null) {
      setState(() {
        players[index] = updatedPlayer;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Players')),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: players.length,
        itemBuilder: (context, index) {
          final p = players[index];

          return Card(
            child: ListTile(
              title: Text('${index + 1}. ${p.name}'),
              subtitle: Text('${p.role} - Age: ${p.age}'),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // UPDATE BUTTON
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _updatePlayer(index),
                  ),

                  // DELETE BUTTON
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deletePlayer(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddPlayerForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}