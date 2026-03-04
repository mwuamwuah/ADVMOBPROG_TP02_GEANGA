import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TP02 ni Geanga',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 198, 226, 198),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          decoration: BoxDecoration(
            color: const Color.fromARGB(155, 226, 76, 76),
            border: Border.all(color: Colors.black, width: 4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'MINI SLAMBOOK APP',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              fontSize: 16,
            ),
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount;

          if (constraints.maxWidth < 600) {
            crossAxisCount = 1;
          } else if (constraints.maxWidth < 1000) {
            crossAxisCount = 2;
          } else {
            crossAxisCount = 3;
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.9,
              children: [
                SlamBookCard(
                  name: 'Myra Angela R. Geanga',
                  nickname: 'Mymy',
                  age: '24',
                  birthday: 'June 23, 2001',
                  zodiac: 'Cancer',
                  favColor: 'Red',
                  favFood: 'Adobo',
                  favSong: 'Lips of an Angel',
                  favMovie: 'Harry Potter',
                  favHobby: 'Playing Online Games',
                  favPhoto: Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image(
                            image: AssetImage('favphotoko1.jpg'),
                            fit: BoxFit.cover,
                            height: 150,
                            width: 250,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image(
                            image: AssetImage('favphotoko2.jpg'),
                            fit: BoxFit.cover,
                            height: 150,
                            width: 250,
                          ),
                        ),
                      ),
                    ],
                  ),
                  favGala: Image(
                    image: AssetImage('favegalako.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                SlamBookCard(
                  name: 'Nicole M. Martinez',
                  nickname: 'Nic',
                  age: '21',
                  birthday: 'August 15, 2004',
                  zodiac: 'Leo',
                  favColor: 'Pink',
                  favFood: 'Sinigang na Baboy',
                  favSong: 'Red by Taylor Swift',
                  favMovie: 'Shes Dating the Gangster',
                  favHobby: 'Watching K-Drama',
                  favPhoto: Image(
                    image: AssetImage('favwithnic.jpg'),
                    fit: BoxFit.cover,
                  ),
                  favGala: Image(
                    image: AssetImage('favpicninic.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                SlamBookCard(
                  name: 'Dominic Jude C. Seguin',
                  nickname: 'Dom',
                  age: '20',
                  birthday: 'October 27, 2005',
                  zodiac: 'Scorpio',
                  favColor: 'Orange',
                  favFood: 'Carbonara',
                  favSong: 'Mystery of Love',
                  favMovie: 'Wicked',
                  favHobby: 'Playing Games',
                  favPhoto: Image(
                    image: AssetImage('favenidom.jpg'),
                    fit: BoxFit.cover,
                  ),
                  favGala: Image(
                    image: AssetImage('favgalanidom.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                SlamBookCard(
                  name: 'Denise Marielle P. Luntao',
                  nickname: 'Dikya',
                  age: '21',
                  birthday: 'August 24, 2004',
                  zodiac: 'Virgo',
                  favColor: 'Purple',
                  favFood: 'Carbonara',
                  favSong: 'Crybaby',
                  favMovie: 'Barcelona: A Love Untold',
                  favHobby: 'Volleyball',
                  favPhoto: Image(
                    image: AssetImage('favpicnidikya.jpg'),
                    fit: BoxFit.cover,
                  ),
                  favGala: Image(
                    image: AssetImage('favgalanidenise.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                SlamBookCard(
                  name: 'Hannah Gabrielle Diamos',
                  nickname: 'Bri',
                  age: '22',
                  birthday: 'September 14, 2003',
                  zodiac: 'Virgo',
                  favColor: 'Blue',
                  favFood: 'Adobo',
                  favSong: 'Iris',
                  favMovie: 'Titanic',
                  favHobby: 'Scatter',
                  favPhoto: Image(
                    image: AssetImage('favpicnibri.jpg'),
                    fit: BoxFit.cover,
                  ),
                  favGala: Image(
                    image: AssetImage('favgalanibri.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SlamBookCard extends StatelessWidget {
  final String name;
  final String nickname;
  final String age;
  final String birthday;
  final String zodiac;
  final String favColor;
  final String favFood;
  final String favSong;
  final String favMovie;
  final String favHobby;
  final Widget favPhoto;
  final Widget favGala;

  const SlamBookCard({
    super.key,
    required this.name,
    required this.nickname,
    required this.age,
    required this.birthday,
    required this.zodiac,
    required this.favColor,
    required this.favFood,
    required this.favSong,
    required this.favMovie,
    required this.favHobby,
    required this.favPhoto,
    required this.favGala,
  });

  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(155, 226, 76, 76),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 246, 192),
                border: Border.all(color: Colors.black, width: 2.5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'ALL ABOUT ME!!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
            const SizedBox(height: 7),
            _info('NAME', name),
            _info('NICK NAME', nickname),
            _info('AGE', age),
            _info('BIRTH DAY', birthday),
            _info('ZODIAC', zodiac),
            const Divider(),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 246, 192),
                border: Border.all(color: Colors.black, width: 2.5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                "FAVORITES",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
            const SizedBox(height: 6),

            _fav('COLOR', favColor),
            _fav('FOOD', favFood),
            _fav('SONG', favSong),
            _fav('MOVIE', favMovie),
            _fav('HOBBY', favHobby),
            const SizedBox(height: 6),
            const Text(
              'MY FAVORITE PHOTO NATIN:',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: SizedBox(height: 150, width: 200, child: favPhoto),
            ),
            const SizedBox(height: 6),
            const Text(
              'MY FAVORITE PHOTO NA GUMALA TAYO:',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: SizedBox(height: 150, width: 200, child: favGala),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              '$label:',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 246, 192),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(value, style: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fav(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Text(
              '$label:',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 246, 192),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(value, style: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
