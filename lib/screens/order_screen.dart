import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';

class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  const BottomNavbar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Pesanan'),
        BottomNavigationBarItem(icon: Icon(Icons.headset_mic), label: 'Bantuan'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
      ],
      type: BottomNavigationBarType.fixed,
    );
  }
}

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNavbar(currentIndex: 1),
      appBar: AppBar(
        title: const Text(
          "Pesanan dalam Proses",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () {},
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        children: [
          _orderCard(
            "Didit Tekhnik",
            "5768 Teknik",
            "26/08/2025 05:28",
            imageUrl: 'https://picsum.photos/seed/didit/200',
          ),
          _orderCard(
            "Danish Jaya",
            "Danish Jaya Teknik",
            "22/02/2025 05:28",
            imageUrl: 'https://picsum.photos/seed/danish/200',
          ),
          _orderCard(
            "Dayu Amanda",
            "Dayu Finance",
            "26/08/2025 05:28",
            imageUrl: null,
          ),
        ],
      ),
    );
  }

  Widget _orderCard(String name, String company, String date, {String? imageUrl}) {
    ImageProvider? imageProvider;
    if (imageUrl != null) {
      imageProvider = NetworkImage(imageUrl);
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: imageUrl != null ? Colors.white : const Color(0xFFF0E6D8),
              backgroundImage: imageProvider,
              child: imageUrl == null ? const SizedBox() : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        company,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        "Menunggu Konfirmasi",
                        style: TextStyle(
                          color: Color(0xFFFFC400),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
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
    );
  }
}
