import 'package:flutter/material.dart';
import 'package:glassmorphism_ui/customized_glass_container.dart';
import 'package:glassmorphism_ui/song_details.dart';

class GlassmorphicHomePage extends StatefulWidget {
  const GlassmorphicHomePage({super.key});

  @override
  State<GlassmorphicHomePage> createState() => _GlassmorphicHomePageState();
}

class _GlassmorphicHomePageState extends State<GlassmorphicHomePage> {
  final albums = [
    {'image': 'cover1.jpg', 'mood': 'Calm', 'numberOfSongs': 120},
    {'image': 'cover2.jpg', 'mood': 'Calm', 'numberOfSongs': 20},
    {'image': 'cover3.jpg', 'mood': 'Calm', 'numberOfSongs': 30},
  ];

  final songs = [
    {'song': 'Shivers', 'singer': 'Ed Sheern'},
    {'song': 'Loser', 'singer': 'Charlie Puth'},
    {'song': 'Levitating', 'singer': 'Dura Lipa'},
    {'song': 'Anti-Hero', 'singer': 'Tyler Swift'},
    {'song': 'Shivers', 'singer': 'Ed Sheern'},
    {'song': 'Shivers', 'singer': 'Ed Sheern'},
    {'song': 'Shivers', 'singer': 'Ed Sheern'},
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/background1.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: CustomizedGlassContainer(
          width: size.width,
          height: size.height,
          borderRadius: 20,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 30,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.search),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.dashboard),
                        ),
                      ],
                    ),
                    Text(
                      "Collections",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),

                    Container(
                      height: 180,
                      width: double.infinity,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: albums.length,
                        itemBuilder: (context, index) {
                          final album = albums[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: CustomizedGlassContainer(
                                  width: 130,
                                  height: 130,
                                  borderRadius: 20,
                                  child: Container(
                                    margin: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'assets/${album['image']}',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                '${album['mood']}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${album['numberOfSongs']} songs',
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    Text(
                      "Recomended",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Container(
                      height: 400,

                      child: ListView.builder(
                        itemCount: songs.length,
                        itemBuilder: (context, index) {
                          final song = songs[index];
                          return ListTile(
                            onTap: (){
                              Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>SongDetails(song: song)));
                            },
                            title: Text(
                              '${song['song']}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              '${song['singer']}',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 18,
                              ),
                            ),
                            trailing: CircleAvatar(
                              radius: 36,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.play_arrow, color: Colors.red),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 50,
                left: 5,
                right: 5,
                child: CustomizedGlassContainer(
                  width: size.width,
                  height: 100,
                  borderRadius: 20,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.pause_circle,
                                color: Colors.red,
                                size: 60,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Shivers',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Ed Sheeran',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.skip_previous,size: 40,),
                            ),
                            const SizedBox(width: 20,),
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.skip_next,size: 40,),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
