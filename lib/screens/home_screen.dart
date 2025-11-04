import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';
import 'order_screen.dart' hide BottomNavbar;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNavbar(currentIndex: 0),
      backgroundColor: const Color.fromARGB(255, 234, 234, 234),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFD400), Color(0xFFFFE766)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Image.asset('logo.png', height: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Hi, Chris",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const Text(
                      "Pilih layanan yang sesuai dengan kebutuhan",
                      style: TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _serviceCard(Icons.build, "Home\nMaintenance"),
                        _serviceCard(Icons.home_repair_service, "Build and\nRenovate"),
                        _serviceCard(Icons.design_services, "Design\nInspiration"),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    ClipRRect(
                      child: Image.asset(
                        'banner_closet.png',
                        width: MediaQuery.of(context).size.width - 32,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _sectionTitle("Official Partner Store"),
              _partnerRow([
                'tegel_soerya.png',
                'propan.png',
                'indogress.png',
              ]),
              const SizedBox(height: 24),
              _sectionTitle("Financial Partner"),
              _partnerRow([
                'kredivo.png',
                'bfisyariah.png',
                'griyaku.png',
              ]),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    ClipRRect(
                      child: Image.asset(
                        'pertanyaan.png',
                        width: MediaQuery.of(context).size.width - 32,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _sectionTitle("Berita"),
              _horizontalList([
                _newsCard(
                  'banner_closet.png',
                  "Era Sudah Digital",
                  "Aplikasi tukang.com jasa...",
                  "5 Oktober 2025",
                ),
                _newsCard(
                  'banner_closet.png',
                  "Benerin Dulu, Bayar Nanti",
                  "Benerin dulu bayarnya nanti...",
                  "20 April 2025",
                ),
                _newsCard(
                  'banner_closet.png',
                  "Tukang.com Hadir Lagi",
                  "Aplikasi tukang.com hadir..",
                  "23 Oktober 2025",
                ),
              ]),
              const SizedBox(height: 16),
              _sectionTitle("Tips"),
              _horizontalList([
                _newsCard(
                  'banner_closet.png',
                  "Kenali Tanda Ban...",
                  "Cara kenali keramik...",
                  "10 Des 2025",
                ),
                _newsCard(
                  'banner_closet.png',
                  "Bingung Pilih Warna?",
                  "Tips memilih warna...",
                  "15 Okt 2025",
                ),
                _newsCard(
                  'banner_closet.png',
                  "Manfaat Tumbuhan pa..",
                  "Banyak manfaat tumbuhan...",
                  "31 Des 2025",
                ),
              ]),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _serviceCard(IconData icon, String title) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFFFD400),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Colors.black, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _partnerRow(List<String> logos) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: logos
            .map((logo) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: Center(
                        child: Image.asset('assets/$logo', height: 32),
                      ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _horizontalList(List<Widget> cards) {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: cards
            .map((c) => Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: c,
                ))
            .toList(),
      ),
    );
  }

  Widget _newsCard(String imagePath, String title, String subtitle, String date) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 80,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              date,
              style: const TextStyle(fontSize: 10, color: Colors.black45),
            ),
          ),
        ],
      ),
    );
  }
}
