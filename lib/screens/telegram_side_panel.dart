import 'package:flutter/material.dart';

class TelegramSidePanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280, // Adjust as needed
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Section
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('images/profile.jpg'), // Replace with actual path
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Houda Houdaa',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Set Emoji Status',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),

          Divider(),

          // Menu Items
          _menuItem(Icons.person, 'My Profile'),
          _menuItem(Icons.group, 'New Group'),
          _menuItem(Icons.campaign_outlined, 'New Channel'),
          _menuItem(Icons.contacts, 'Contacts'),
          _menuItem(Icons.call, 'Calls'),
          _menuItem(Icons.bookmark, 'Saved Messages'),
          _menuItem(Icons.settings, 'Settings'),

          // Night Mode Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.nightlight_round, color: Colors.grey[700]),
                    SizedBox(width: 12),
                    Text(
                      'Night Mode',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Switch(value: false, onChanged: (val) {}),
              ],
            ),
          ),

          Spacer(),

          // Footer
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Text(
              'Telegram Desktop\nVersion 5.14.2 x64 – About',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700]),
          SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
