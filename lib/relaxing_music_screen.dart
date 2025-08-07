import 'package:flutter/material.dart';

class SongDetailScreen extends StatelessWidget {
  final String songTitle;
  final String artistName;
  final String genre;
  final String lyrics;
  final String imageAsset;
  final String description;

  const SongDetailScreen({
    Key? key,
    required this.songTitle,
    required this.artistName,
    required this.genre,
    required this.lyrics,
    required this.imageAsset,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black87),
            onPressed: () {
              // TODO: Add to favorites logic here
            },
          ),
          IconButton(
            icon: const Icon(Icons.download_for_offline_outlined, color: Colors.black87),
            onPressed: () {
              // TODO: Add download logic here
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'ກ່ຽວກັບເພງ:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ແນວເພງ:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    genre,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Album art with rounded corners
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                imageAsset,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Text(
                        'ບໍ່ພົບຮູບພາບ',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            Text(
              songTitle,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              artistName,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),

            // Lyrics
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'ເນື້ອເພງ:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              lyrics,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class RelaxingMusicScreen extends StatelessWidget {
  const RelaxingMusicScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF8B85FF).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: Color(0xFF8B85FF)),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Relaxing\nMusic',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
        actions: const [
          SizedBox(width: 56), // Placeholder to align the title to the right
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            _buildSongCard(
              context: context,
              title: 'Billie Eilish - "Birds of a Feather"',
              duration: '4 mins',
              genre: 'Indie Pop / Alternative Pop / Dream Pop / Ballad',
              lyrics: 'I want you to stay \n'
                  '\'Til I\'m in the grave\n'
                  '\'Til I rot away, dead and buried\n'
                  '\'Til I\'m in the casket you carry\n'
                  'If you go, I\'m going too, uh\n'
                  '\'Cause it was always you, alright\n'
                  'And if I\'m turnin\' blue, please don\'t save me\n'
                  'Nothing left to lose without my baby\n'
                  'Birds of a feather, we should stick together, I know\n'
                  'I said I\'d never think I wasn\'t better alone\n'
                  'Can\'t change the weather, might not be forever\n'
                  'But if it\'s forever, it\'s even better\n'
                  'And I don\'t know what I\'m cryin\' for\n'
                  'I don\'t think I could love you more\n'
                  'It might not be long, but baby, I\n'
                  'I\'ll love you \'til the day that I die\n'
                  '\'Til the day that I die\n'
                  '\'Til the light leaves my eyes\n'
                  '\'Til the day that I die\n'
                  'I want you to see, hm\n'
                  'How you look to me, hm\n'
                  'You wouldn\'t believe if I told ya\n'
                  'You would keep the compliments I throw ya\n'
                  'But you\'re so full of shit, uh\n'
                  'Tell me it\'s a bit, no\n'
                  'Say you don\'t see it, your mind\'s polluted\n'
                  'Say you wanna quit, don\'t be stupid\n'
                  'And I don\'t know what I\'m cryin\' for\n'
                  'I don\'t think I could love you more\n'
                  'Might not be long, but baby, I\n'
                  'Don\'t wanna say goodbye\n'
                  'Birds of a feather, we should stick together, I know (\'til the day that I die)\n'
                  'I said I\'d never think I wasn\'t better alone (\'til the light leaves my eyes)\n'
                  'Can\'t change the weather, might not be forever (\'til the day I die)\n'
                  'But if it\'s forever, it\'s even better\n'
                  'I knew you in another life\n'
                  'You had that same look in your eyes\n'
                  'I love you, don\'t act so surprised',
              imageAsset: 'assets/images/bird of feather.png',
              description: 'Bird of the feather\nໝາຍເຖິງຄົນທີ່ຄ້າຍກັນມັກດຶງດູດກັນ ແລະ ຢູ່ນຳກັນໃນເພງນີ້ Billie eilish\n ໄດ້ເວົ້າເຖິງຄວາມສຳພັນທີ່ລາວຮູ້ສຶກມີຄວາມຜູກພັນເລິກເຊິ່ງຂອງລາວກັບຄົນໆໜຶ່ງຈົນຢາກຢູ່ນຳກັນຕະຫຼອດໄປໃນວັນທີ່ຕາຍໄປແລ້ວກໍຕາມ',
            ),
            _buildSongCard(
              context: context,
              title: 'Lana Del Rey - "Let the Light In"',
              duration: '4 mins',
              subtitle: '(feat. Father John Misty)',
              genre: 'Alternative Pop / Dream Pop / Country',
              lyrics: 'Pick you up at home, quarter to three\n'
                  'Ask you if you want somethin\' to eat\n'
                  'Drive around, get drunk, do it over again\n'
                  'Wake you up at night, quarter to one\n'
                  'I can never stop, wanna have fun\n'
                  'Don\'t be actin\' like I\'m the kinda girl who can sleep\n'
                  '\'Cause every time you say you\'re gonna go\n'
                  'I just smile, \'cause babe, I already know\n'
                  'You know I got nothin\' under this overcoat\n'
                  'Ooh, let the light in\n'
                  'At your back door yelling \'cause I wanna come in\n'
                  'Ooh, turn your light on\n'
                  'Look at us, you and I, back at it again\n'
                  'Pick you up around quarter to two\n'
                  'Usually we got nothin\' to do\n'
                  'Screw it, maybe you should go and record some other songs\n'
                  'Got my dress on tight \'cause you know that I\n'
                  'Look shinin\' in the light, there\'s so much ridin\'\n'
                  'On this life and how we write our love song\n'
                  'Ooh, let the light in\n'
                  'At your back door yelling \'cause I wanna come in\n'
                  'Ooh, turn your light on\n'
                  'Look at us, you and me back at it again\n'
                  '\'Cause I love, to love, to love, to love you\n'
                  'I hate to hate, to hate, to hate you\n'
                  'Put The Beatles on, light the candles, go back to bed\n'
                  '\'Cause I wanna, wanna, wanna want you\n'
                  'I need to, need to, need to need you\n'
                  'Put the TV on and flowers in a vase, lie your head\n'
                  'Ooh, let the light in\n'
                  'At your back door yelling \'cause I wanna come in\n'
                  'Ooh, turn your light on\n'
                  'Look at us, you and me back at it again',
              imageAsset: 'assets/images/dana del rey.png',
              description: 'ມີຄວາມໝາຍເລິກເຊິ່ງກ່ຽວກັບຄວາມຮັກໃນຄວາມສໍາພັນທີ່ອາດຈະບໍ່\nເທົ່າທຽມກັນແຕ່ລາວຫວັງວ່າອີກຝ່າຍຈະເປີດໃຈຂອງລາວ ຫຼື ເອົາຄວາມ\nຮັກຂອງລາວມາໃນໂລກຂອງເຂົາ',
            ),
            _buildSongCard(
              context: context,
              title: 'Claire - "Bags"',
              duration: '3 mins',
              genre: 'Indie Pop',
              lyrics: 'Sample lyrics for Bags...',
              imageAsset: 'assets/images/claire_bags_album_art.png',
              description: 'ເພງ "Bags" ຂອງ Claire. ເພງນີ້ແມ່ນແນວອິນດີປັອບທີ່ເວົ້າເຖິງຄວາມຮູ້ສຶກສັບສົນໃນຄວາມສຳພັນ ແລະອາລົມທີ່ຂຶ້ນໆລົງໆ.',
            ),
            _buildSongCard(
              context: context,
              title: 'Gracie Abrams - "Where do we go now?"',
              duration: '3 mins',
              genre: 'Pop',
              lyrics: 'Sample lyrics for Where do we go now?...',
              imageAsset: 'assets/images/gracie_abrams_album_art.png',
              description: 'ເພງ "Where do we go now?" ຂອງ Gracie Abrams ແມ່ນເພງປັອບທີ່ເວົ້າເຖິງຄວາມບໍ່ແນ່ນອນໃນຄວາມສຳພັນ ແລະ ຄໍາຖາມກ່ຽວກັບອະນາຄົດທີ່ຍັງຄຸມເຄືອ.',
            ),
            _buildSongCard(
              context: context,
              title: 'Phoebe Bridgers - "Motion Sickness"',
              duration: '4 mins',
              genre: 'Indie Rock / Alternative Folk',
              lyrics: 'Sample lyrics for Motion Sickness...',
              imageAsset: 'assets/images/phoebe_bridgers_album_art.png',
              description: 'ເພງ "Motion Sickness" ຂອງ Phoebe Bridgers ແມ່ນເພງແນວອິນດີຮັອກທີ່ເລົ່າເຖິງຄວາມຮູ້ສຶກຫຼັງຄວາມສຳພັນທີ່ເຈັບປວດ ແລະຊັບຊ້ອນ.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSongCard({
    required BuildContext context,
    required String title,
    required String duration,
    String? subtitle,
    required String genre,
    required String lyrics,
    required String imageAsset,
    required String description,
  }) {
    String songTitle = title.split(' - ')[1].replaceAll('"', '');
    String artistName = title.split(' - ')[0];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SongDetailScreen(
              songTitle: songTitle,
              artistName: artistName,
              genre: genre,
              lyrics: lyrics,
              imageAsset: imageAsset,
              description: description,
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F2F7),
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
                      color: Colors.black,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  Text(
                    duration,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.play_circle_fill, color: Color(0xFF8B85FF), size: 40),
          ],
        ),
      ),
    );
  }
}