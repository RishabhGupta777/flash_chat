import 'package:flash_chat/view/screens/ChatScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flash_chat/controller/searchUser_controller.dart';
import 'package:flash_chat/model/user.dart';



class SearchScreen extends StatelessWidget {
   SearchScreen({Key? key}) : super(key: key);
TextEditingController searchQuery = TextEditingController();

final SearchUserController searchController = Get.put(SearchUserController());
  @override
  Widget build(BuildContext context) {
    return Obx(() {
        return Scaffold(
          appBar: AppBar(

            title: TextFormField(
                decoration: new InputDecoration(
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    contentPadding:
                    EdgeInsets.only(left: 15, bottom: 11, top: 11, right: 15),
                    hintText: "Search Username"
                ),
              controller: searchQuery ,
              onChanged: (value){  // this runs on every keystroke
              searchController.searchUser(value.trim());
            },),


          ),
          body:  searchController.searchedUsers.isEmpty ?   Center(
            child: Text("Search Users!"),
          ) :
          ListView.builder(
              itemCount: searchController.searchedUsers.length,
              itemBuilder: (context, index){
            myUser user = searchController.searchedUsers[index];

            return ListTile(
              onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatScreen(receiver: user.uid)));},
              leading: CircleAvatar(backgroundImage: NetworkImage(user.profilePhoto),),
              title: Text(user.name),
            );
          })
          ,
        );
      }
    );
  }
}
