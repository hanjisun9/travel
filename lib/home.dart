import 'package:flutter/material.dart';
import 'package:travel/detail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> destinations = [
    {
      "image": "assets/images/img1.png",
      "title": "Disneyland Japan",
      "location": "Tokyo, Japan",
      "rating": 4.7,
      "tags": ["Japan", "Disneyland"],
      "isFavorite": false,
      "teks" : "Tokyo Disneyland is a world-renowned theme park located in Urayasu, Chiba Prefecture, Japan.\n As the first Disney theme park built outside the United States, it has become one of the most iconic tourist destinations in Asia and attracts millions of visitors every year from around the world.\nThe park offers a magical experience through a wide variety of attractions inspired by classic and modern Disney stories.\nVisitors can enjoy thrilling rides, interactive attractions, and beautifully designed themed areas such as Fantasyland, Adventureland, Tomorrowland, and Westernland, each offering a unique atmosphere and unforgettable adventures.\nIn addition to rides, Tokyo Disneyland is famous for its spectacular parades and live shows.\nColorful daytime parades and dazzling nighttime performances bring Disney characters to life, creating a joyful and immersive experience for guests of all ages.\nTokyo Disneyland also provides a wide range of themed restaurants, snack stalls, and souvenir shops.\nVisitors can taste unique Japanese-style Disney food, enjoy seasonal menus, and bring home exclusive merchandise that can only be found in the park.\nThroughout the year, the park hosts special seasonal events such as Halloween, Christmas, and Easter celebrations.\nThese events feature limited-time decorations, costumes, and performances, making every visit feel fresh and special, even for returning guests.\nWith its excellent service, clean environment, and attention to detail, Tokyo Disneyland offers more than just entertainment.\nIt creates unforgettable memories and magical moments, making it a perfect destination for families, couples, and travelers seeking joy, fantasy, and adventure in Japan."
    },
    {
      "image": "assets/images/img2.png",
      "title": "Eiffel Tower",
      "location": "Paris, France",
      "rating": 4.8,
      "tags": ["France", "Paris"],
      "isFavorite": false,
      "teks" : "The Eiffel Tower is one of the most iconic landmarks in the world, located in the heart of Paris, France.\nBuilt in 1889 for the World’s Fair, this iron tower has become a global symbol of romance, art, and French culture.\nStanding tall along the Seine River, the Eiffel Tower offers breathtaking panoramic views of Paris from its observation decks.\nVisitors can enjoy stunning sights of famous landmarks, beautiful city streets, and magical sunsets, especially in the evening.\nThe tower features restaurants, cafés, and souvenir shops that provide a unique experience for travelers.\nAt night, the Eiffel Tower lights up with sparkling illuminations, creating an unforgettable atmosphere that attracts visitors from all over the world.\nWith its rich history, elegant design, and charming surroundings, the Eiffel Tower is a must-visit destination for anyone traveling to Paris."
    },
    {
      "image": "assets/images/img8.png",
      "title": "Burg Eltz",
      "location": "Wierschem, Germany",
      "rating": 4.7,
      "tags": ["Germany", "Wierschem"],
      "isFavorite": false,
      "teks" : "Burg Eltz is a stunning medieval castle located in the hills of Wierschem, Germany, surrounded by lush forests and natural beauty.\Built over 850 years ago, the castle has remained remarkably well preserved and is still owned by the same noble family for generations.\nThe castle is famous for its fairy-tale architecture, featuring tall towers, wooden balconies, and stone walls that reflect classic medieval design.\nInside, visitors can explore historic rooms filled with original furniture, weapons, artworks, and treasures from the Middle Ages.\nBurg Eltz is nestled in a quiet valley, offering a peaceful atmosphere away from crowded tourist areas.\nA scenic hiking trail leads to the castle, making the journey as memorable as the destination itself.\nWith its rich history, breathtaking scenery, and authentic medieval charm, Burg Eltz is a perfect destination for history lovers and nature enthusiasts."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(),
            const SizedBox(height: 20),
            _buildSearch(),
            const SizedBox(height: 25),
            _buildPopularHeader(),
            const SizedBox(height: 15),
            _buildDestinationSlider(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      elevation: 0,
      toolbarHeight: 80,
      backgroundColor: const Color.fromARGB(255, 29, 103, 193),
      title: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage('assets/images/pvp.jpeg'),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Hello",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              Text(
                "Na Jaemin",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications),
          color: Colors.white,
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return RichText(
      text: const TextSpan(
        style: TextStyle(fontSize: 24, color: Colors.black),
        children: [
          TextSpan(text: "Find your happiness\n"),
          TextSpan(
            text: "with Us",
            style: TextStyle(
              color: Color.fromARGB(255, 29, 103, 193),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        hintText: "Find some place",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white60,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.4)),
        ),
      ),
      onChanged: (value) {
        print("Search: $value");
      },
    );
  }

  Widget _buildPopularHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Popular Destination",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Text(
          "View all",
          style: TextStyle(color: Color.fromARGB(255, 29, 103, 193)),
        ),
      ],
    );
  }

  Widget _buildDestinationSlider() {
    return SizedBox(
      height: 396,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          return _destinationCard(index);
        },
      ),
    );
  }

  Widget _destinationCard(int index) {
    final data = destinations[index];
    final List<String> tags = List<String>.from(data['tags']);

    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailPage(data: data)),
          );
        },
        child: Card(
          color: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Image.asset(
                      data['image'],
                      height: 286,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    top: 10,
                    right: 10,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          destinations[index]['isFavorite'] =
                              !destinations[index]['isFavorite'];
                        });
                      },
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.favorite,
                          size: 18,
                          color: data['isFavorite'] ? Colors.red : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Positioned(
                      left: 10,
                      bottom: 10,
                      child: Row(
                        children: List.generate(
                          tags.length,
                          (i) => Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 232, 244, 255),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color.fromARGB(255, 98, 125, 184),
                                width: 1.2,
                              ),
                            ),

                            child: Text(
                              tags[i],
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data['title'],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          data['rating'].toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          data['location'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
