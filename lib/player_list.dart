import 'package:flutter/material.dart';
import 'package:cricket_player_management/player.dart' as model;
import 'package:cricket_player_management/player_db.dart' as db;
import 'package:cricket_player_management/player_form.dart';

class PlayerList extends StatefulWidget {
  const PlayerList({super.key});

  @override
  State<PlayerList> createState() => _PlayerListState();
}

class _PlayerListState extends State<PlayerList> {
  late Future<List<model.Player>> _playerList;

  @override
  void initState() {
    super.initState();
    _refreshPlayers();
  }

  void _refreshPlayers() {
    setState(() {
      _playerList = db.PlayerDatabase.instance.readAllPlayers();
    });
  }

  Future<void> _editPlayer(model.Player player) async {
    final updatedPlayer = await Navigator.push<model.Player>(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerForm(player: player),
      ),
    );

    if (updatedPlayer != null) {
      await db.PlayerDatabase.instance.updatePlayer(updatedPlayer);
      _refreshPlayers();
    }
  }

  Color _getColorForPlayer(String name) {
    switch (name.toLowerCase()) {
      case 'virat kohli':
        return Colors.orange.shade200;
      case 'shakib al hasan':
        return Colors.green.shade200;
      case 'bumrah':
        return Colors.blue.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<model.Player>>(
      future: _playerList,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No players found.'));
        }

        final players = snapshot.data!;
        return ListView.builder(
          itemCount: players.length,
          itemBuilder: (context, index) {
            final player = players[index];
            return Card(
              color: _getColorForPlayer(player.name),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                title: Text(player.name),
                subtitle: Text('${player.role}, Age: ${player.age}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [      
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editPlayer(player),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        if (player.id != null) {
                          await db.PlayerDatabase.instance.deletePlayer(player.id!);
                          _refreshPlayers();
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
