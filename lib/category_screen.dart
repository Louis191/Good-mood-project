import 'package:flutter/material.dart';
import 'relaxing_music_screen.dart';
import 'lofi_music_screen.dart';
import 'sad_music_screen.dart';
import 'motivated_music_screen.dart';
import 'user_screen.dart';
import 'home_screen.dart';
import 'lovely_music_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        title: const Text(
          'About Your \nFeeling',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose your vibes:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24.0),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                children: [
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: const Color(0xFF8B85FF),
                    image: 'assets/images/relax.png',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RelaxingMusicScreen())),
                  ),
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: Colors.pink.shade100,
                    image: 'assets/images/lofi.png',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoFiMusicScreen())),
                  ),
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: Colors.orange.shade100,
                    image: 'assets/images/lovely.png',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LovelyMusicScreen())),
                  ),
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: Colors.blue.shade200,
                    image: 'assets/images/sad.png',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SadHeartbrokenMusicScreen())),
                  ),
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: Colors.green.shade200,
                    image: 'assets/images/motivated.png',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MotivatedMusicScreen())),
                  ),
                  _buildFeelingCard(
                    context: context,
                    title: '',
                    color: const Color(0xFF38435C),
                    image: 'assets/images/dreamy.png',
                    onTap: () {
                      // TODO: Add dreamy music screen navigation
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Category'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
        ],
        currentIndex: 1,
        selectedItemColor: const Color(0xFF8B85FF),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const UserScreen()));
          }
        },
      ),
    );
  }

  Widget _buildFeelingCard({
    required BuildContext context,
    required String title,
    required Color color,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: color.withOpacity(0.8),
          borderRadius: BorderRadius.circular(24.0),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24.0),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Text(
                    'Image not found',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24.0),
                  bottomRight: Radius.circular(24.0),
                ),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
