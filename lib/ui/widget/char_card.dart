import 'package:flutter/material.dart';

import '../../domain/entity/char.dart';
import '../page/detail_page.dart';

class CharCard extends StatelessWidget {
  final Char char;

  const CharCard({super.key, required this.char});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailPage(char: char)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: const Color(0xFFDCE8E3),
                backgroundImage: char.image.isNotEmpty
                    ? NetworkImage(char.image)
                    : null,
                child: char.image.isEmpty
                    ? Text(
                        char.name[0],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      char.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F1ED),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        char.house,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2F5D50),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Color(0xFF7A8B85),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
