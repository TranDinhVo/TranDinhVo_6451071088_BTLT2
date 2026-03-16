import 'package:flutter/material.dart';
import '../../widget/avatar_widget.dart';
import '../../widget/profile_info_widget.dart';
import '../../widget/edit_button_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00796B),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Phần nội dung chính nằm giữa màn hình
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  AvatarWidget(),
                  SizedBox(height: 20),
                  ProfileInfoWidget(
                    name: 'Tran Dinh Vo',
                    email: 'trandinhvo1809@gmail.com',
                  ),
                  SizedBox(height: 28),
                  EditButtonWidget(),
                ],
              ),
            ),
          ),


          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            color: Colors.white,
            alignment: Alignment.center,
            child: const Text(
              'TRẦN ĐÌNH VÕ - 6451071088',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}