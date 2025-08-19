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
      body: Center(
        child: Text('Welcome to the Box Hub!'),
      ),
    );
  }
}
