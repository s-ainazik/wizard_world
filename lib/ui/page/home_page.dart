import 'package:flutter/material.dart';

import '../../data/repo/char_repo_impl.dart';
import '../../data/src/char_api.dart';
import '../../domain/entity/char.dart';
import '../../domain/repo/char_repo.dart';
import '../widget/char_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final CharRepo repo;
  late final Future<List<Char>> charsFuture;

  @override
  void initState() {
    super.initState();

    repo = CharRepoImpl(api: CharApi());
    charsFuture = repo.getChars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wizard World'), centerTitle: false),
      body: FutureBuilder<List<Char>>(
        future: charsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error loading characters'));
          }

          final chars = snapshot.data ?? [];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2F5D50), Color(0xFF4A7A6B)],
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Персонажи Гарри Поттер',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Список персонажей фильма Гарри Поттер',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Персонажи',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...chars.map((char) => CharCard(char: char)),
            ],
          );
        },
      ),
    );
  }
}
