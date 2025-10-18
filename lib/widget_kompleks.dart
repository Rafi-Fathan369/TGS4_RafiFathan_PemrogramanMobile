import 'package:flutter/material.dart';

class WidgetKompleksPage extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) onThemeToggle;

  const WidgetKompleksPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> users = [
      {
        'name': 'Rafi Fathan',
        'desc': 'Mahasiswa PTI',
        'image': 'assets/images/rafi.png',
      },

      {'name': 'Fathan', 'desc': 'Cyber Security'},
      {'name': 'Gandari', 'desc': 'Pemrograman Mobile'},
    ];

   
    final List<Map<String, dynamic>> products = [
      {'icon': Icons.phone_android, 'title': 'Smartphone'},
      {'icon': Icons.laptop, 'title': 'Laptop'},
      {'icon': Icons.watch, 'title': 'Smartwatch'},
      {'icon': Icons.headphones, 'title': 'Headphones'},
      {'icon': Icons.camera_alt, 'title': 'Camera'},
      {'icon': Icons.tv, 'title': 'Television'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Widget Kompleks',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
         
          Row(
            children: [
              const Icon(Icons.wb_sunny_outlined),
              Switch(
                value: isDarkMode,
                onChanged: onThemeToggle,
                activeColor: Colors.tealAccent,
                inactiveThumbColor: Colors.grey,
              ),
              const Icon(Icons.dark_mode_outlined),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              ' ListView ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.tealAccent,
                      backgroundImage:
                          user['image'] != null && user['image']!.isNotEmpty
                          ? AssetImage(user['image']!)
                          : null,
                      child: user['image'] == null || user['image']!.isEmpty
                          ? Text(
                              user['name']![0],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            )
                          : null,
                    ),
                    title: Text(user['name']!),
                    subtitle: Text(user['desc']!),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Kamu memilih ${user['name']}')),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            const Text(
              ' GridView',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: products.map((product) {
                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product['title']} diklik!')),
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          product['icon'],
                          size: 40,
                          color: Colors.tealAccent,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product['title'],
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
