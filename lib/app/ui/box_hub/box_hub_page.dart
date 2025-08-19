import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BoxHubPage extends ConsumerStatefulWidget {
  const BoxHubPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BoxHubPageState();
}

class _BoxHubPageState extends ConsumerState<BoxHubPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Box Hub'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Card(
            child: ListTile(
              title: Text('Mapa'),
              subtitle: Text('Description of Box 1'),
              onTap: () {
                Navigator.of(context).pushNamed("/box/map");
              },
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Box 1'),
              subtitle: Text('Description of Box 1'),
              onTap: () {
                // Handle box tap
              },
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Box 1'),
              subtitle: Text('Description of Box 1'),
              onTap: () {
                // Handle box tap
              },
            ),
          ),
        ],
      ),
    );
  }
}
