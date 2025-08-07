import 'package:flutter/material.dart';

class SleepingMusicScreen extends StatelessWidget {
  const SleepingMusicScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141F48),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: Color(0xFF8B85FF)),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Sleeping\nMusic',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
        actions: const [
          SizedBox(width: 56),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            _buildSongCard(
              title: 'Billie Eilish – "I love you"',
              duration: '4mins',
            ),
            _buildSongCard(
              title: 'Ed Sheeran – "Photograph" (Acoustic)',
              duration: '3mins',
            ),
            _buildSongCard(
              title: 'Kina Grannis – "In Your Arms"',
              duration: '3mins',
            ),
            _buildSongCard(
              title: 'Iron & Wine – "Such Great Heights" (Acoustic)',
              duration: '3mins',
            ),
            _buildSongCard(
              title: 'Lana Del Rey – "Cinnamon Girl"',
              duration: '4mins',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSongCard({required String title, required String duration}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  duration,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.play_circle_fill, color: Color(0xFF8B85FF), size: 40),
        ],
      ),
    );
  }
}