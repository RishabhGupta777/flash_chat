import 'package:flash_chat/view/screens/chat_users.dart';
import 'package:flash_chat/view/screens/edit_profile_screen.dart';
import 'package:flash_chat/constants.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int pageIdx = 0;

@override
  void initState() {
    // TODO: implement initState
    super.initState();


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
type: BottomNavigationBarType.fixed,
        backgroundColor: backgroundColor,
        onTap: (index){
  setState(() {
    pageIdx = index;
  });
        },
        currentIndex: pageIdx,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 25),
            label: 'Home'

          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.dynamic_feed_outlined, size: 25),
              label: 'Feed'

          ),



          BottomNavigationBarItem(
              icon: Icon(Icons.video_collection_outlined, size: 25),
              label: 'Shorts'

          ),

          // BottomNavigationBarItem(
          //     icon: Icon(Icons.message, size: 25),
          //     label: 'Messages'
          //
          // ),

          BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 25),
              label: 'Profile'

          ),
        ],
      ),
      body: Center(
        child: [
          ChatUsers(),
          EditProfileScreen(),
        ][pageIdx],
      ),
    );
  }
}
