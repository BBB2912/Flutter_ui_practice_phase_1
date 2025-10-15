import 'package:flutter/material.dart';
import 'package:glassmorphism_ui/customized_glass_container.dart';

class SongDetails extends StatefulWidget {
  const SongDetails({super.key, required this.song});

  final Map<String, dynamic> song;

  @override
  State<SongDetails> createState() => _SongDetailsState();
}

class _SongDetailsState extends State<SongDetails> {
  double _value = 0.2;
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.arrow_back),
                        
                      ),
                    ),
                    Text('Listen Now',style: TextStyle(color: Colors.white),),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.more_vert),
                    ),
                  ],
                ),

                CustomizedGlassContainer(
                  width: 200,
                  height: 200,
                  borderRadius: 20,
                  child: Container(
                    margin: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: const DecorationImage(
                        image: AssetImage('assets/background1.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.song['song']}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Text(
                      '${widget.song['singer']}',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                Slider(
                  value: _value,
                  activeColor: Colors.redAccent,
                  inactiveColor: Colors.white54,
                  thumbColor: Colors.white,
                  onChanged: (newvalue) {
                    setState(() {
                      _value = newvalue;
                    });
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.skip_previous,size: 30,),
                    ),
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.pause,size: 30,color: Colors.white,),
                    ),
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.skip_previous,size: 30,),
                    )
                  ],
                ),
                const SizedBox(height: 50,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
