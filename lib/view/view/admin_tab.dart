import 'package:flutter/material.dart';

const Color espressoBrown = Color(0xFF4A2C2A);
const Color caramelGold = Color(0xFFC89B3F);
const Color darkText = Color(0xFF3D3D3D);

class AdminTab extends StatelessWidget {
  final String name;
  final String email;
  final String imageUrl;

  const AdminTab({
    super.key,
    required this.name,
    required this.email,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Admin Profile'),
        backgroundColor: Color(0xFFD5AFA1),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 60,
              backgroundColor: caramelGold.withOpacity(0.3),
              backgroundImage: imageUrl.isNotEmpty
                  ? NetworkImage(imageUrl)
                  : const AssetImage('assets/image/cofe_banner.png')
                        as ImageProvider,
            ),
            const SizedBox(height: 20),
            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: espressoBrown,
              ),
            ),
            const SizedBox(height: 8),
            Text(email, style: const TextStyle(fontSize: 16, color: darkText)),
            const SizedBox(height: 30),
            Divider(color: espressoBrown.withOpacity(0.3)),
            const SizedBox(height: 20),
            _buildInfoTile(Icons.settings, 'Account Settings', () {}),
            _buildInfoTile(Icons.history, 'Activity Log', () {}),
            _buildInfoTile(Icons.logout, 'Log Out', () {
              // TODO: handle logout
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: espressoBrown),
      title: Text(
        title,
        style: const TextStyle(
          color: darkText,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: darkText),
      onTap: onTap,
    );
  }
}
