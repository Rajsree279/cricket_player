import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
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
    Player(name: 'Rohit Sharma', role: 'Batter', age: 37),
    Player(name: 'Jasprit Bumrah', role: 'Bowler', age: 30),
    Player(name: 'Rishabh Pant', role: 'Wicket-keeper', age: 27),
    Player(name: 'MS Dhoni', role: 'Wicket-keeper', age: 42),
    Player(name: 'Hardik Pandya', role: 'All-Rounder', age: 31),
    Player(name: 'Suryakumar Yadav', role: 'Batter', age: 34),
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
      MaterialPageRoute(builder: (_) => PlayerForm(player: players[index])),
    );

    if (updatedPlayer != null) {
      setState(() {
        players[index] = updatedPlayer;
      });
    }
  }

  void _logout() async {
    try {
      await Supabase.instance.client.auth.signOut();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Logged out successfully')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Logout failed: ${error.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Players'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            itemCount: players.length,
            itemBuilder: (context, index) {
              final p = players[index];

              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: Icon(
                    Icons.sports_cricket,
                    color: Colors.blueAccent,
                    size: 32,
                  ),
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
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddPlayerForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
