//1462300086 - Arvendo Adrean Valentino
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aktivitas 2 - Portal Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0084FF),
          primary: const Color(0xFF0084FF),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  
  int _selectedIndex = 2; 

  
  final String _name = 'Arvendo Adrean';
  final String _nbi = '1462300086';
  final String _email = 'arvendoadrean@gmail.com';
  final String _alamat = 'Surabaya';
  final String _instagram = 'arvendo_adrean';

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    final List<Widget> screens = [
      HomeScreen(
        onMenuTap: (menuName) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Membuka menu: $menuName'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
      ),
      const ScheduleScreen(),
      ProfileScreen(
        name: _name,
        nbi: _nbi,
        email: _email,
        alamat: _alamat,
        instagram: _instagram,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: screens[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              spreadRadius: 1,
            )
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF0084FF),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white60,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Jadwal',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_pin),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}


class HomeScreen extends StatelessWidget {
  final Function(String) onMenuTap;

  HomeScreen({super.key, required this.onMenuTap});

  
  final List<Map<String, dynamic>> menus = [
    {
      'title': 'Dashboard Akademik',
      'desc': 'Informasi ringkas akademik Anda',
      'icon': Icons.dashboard_rounded,
      'color': Colors.blue,
    },
    {
      'title': 'Jadwal Perkuliahan',
      'desc': 'Lihat jadwal kelas dan praktikum',
      'icon': Icons.calendar_month_rounded,
      'color': Colors.indigo,
    },
    {
      'title': 'Riwayat Nilai',
      'desc': 'Transkrip nilai KHS dan IPS/IPK',
      'icon': Icons.grade_rounded,
      'color': Colors.amber,
    },
    {
      'title': 'Presensi Kehadiran',
      'desc': 'Cek persentase kehadiran kuliah',
      'icon': Icons.fact_check_rounded,
      'color': Colors.teal,
    },
    {
      'title': 'Keuangan & SPP',
      'desc': 'Status pembayaran dan tagihan',
      'icon': Icons.account_balance_wallet_rounded,
      'color': Colors.green,
    },
    {
      'title': 'Perpustakaan Digital',
      'desc': 'Peminjaman buku dan e-journal',
      'icon': Icons.menu_book_rounded,
      'color': Colors.purple,
    },
    {
      'title': 'Layanan Konseling',
      'desc': 'Konsultasi dengan dosen wali',
      'icon': Icons.support_agent_rounded,
      'color': Colors.orange,
    },
    {
      'title': 'Pengaturan Aplikasi',
      'desc': 'Kustomisasi tema dan notifikasi',
      'icon': Icons.settings_rounded,
      'color': Colors.grey,
    },
    {
      'title': 'Pusat Bantuan',
      'desc': 'FAQ dan kontak bantuan Lab/Jurusan',
      'icon': Icons.help_outline_rounded,
      'color': Colors.red,
    },
    {
      'title': 'Tentang Pengembang',
      'desc': 'Informasi detail aplikasi Aktivitas 2',
      'icon': Icons.info_outline_rounded,
      'color': Colors.blueGrey,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        title: const Text(
          'Aktivitas 2 - Home',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: Colors.black87),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFF0084FF), Colors.blue.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Silakan akses fitur perkuliahan Anda melalui daftar menu di bawah ini.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              'Menu Perkuliahan (Scroll ke Bawah)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
              itemCount: menus.length,
              itemBuilder: (context, index) {
                final menu = menus[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (menu['color'] as Color).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        menu['icon'],
                        color: menu['color'],
                        size: 26,
                      ),
                    ),
                    title: Text(
                      menu['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        menu['desc'],
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: Colors.black38,
                    ),
                    onTap: () => onMenuTap(menu['title']),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  final List<Map<String, dynamic>> schedules = const [
    {
      'day': 'Senin',
      'subject': 'Pemrograman Aplikasi Bergerak',
      'time': '08:00 - 10:30',
      'room': 'Lab Komputer L702',
      'lecturer': 'Dr. Arvendo Adrean, M.T.',
      'color': Colors.blue,
    },
    {
      'day': 'Selasa',
      'subject': 'Pengembangan Perangkat Lunak',
      'time': '10:45 - 13:15',
      'room': 'Ruang Teori R304',
      'lecturer': 'Drs. Valentino, M.Kom.',
      'color': Colors.indigo,
    },
    {
      'day': 'Rabu',
      'subject': 'Kecerdasan Buatan',
      'time': '13:30 - 16:00',
      'room': 'Lab AI L501',
      'lecturer': 'Prof. Adrean Valentino, Ph.D.',
      'color': Colors.purple,
    },
    {
      'day': 'Kamis',
      'subject': 'Keamanan Informasi',
      'time': '08:00 - 10:30',
      'room': 'Ruang Teori R401',
      'lecturer': 'Ir. Arvendo A., M.Cs.',
      'color': Colors.teal,
    },
    {
      'day': 'Jumat',
      'subject': 'Etika Profesi IT',
      'time': '14:00 - 15:40',
      'room': 'Ruang Teori R102',
      'lecturer': 'Dra. Adrean V., M.Hum.',
      'color': Colors.orange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        title: const Text(
          'Jadwal Kuliah Mingguan',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schedules.length,
        itemBuilder: (context, index) {
          final item = schedules[index];
          return Card(
            elevation: 3,
            shadowColor: (item['color'] as Color).withValues(alpha: 0.15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border(
                  left: BorderSide(
                    color: item['color'] as Color,
                    width: 6,
                  ),
                ),
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: (item['color'] as Color).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item['day'],
                          style: TextStyle(
                            color: item['color'] as Color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Text(
                        item['time'],
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['subject'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 14, color: Colors.black45),
                      const SizedBox(width: 4),
                      Text(
                        item['room'],
                        style: const TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.person_outline, size: 14, color: Colors.black45),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item['lecturer'],
                          style: const TextStyle(color: Colors.black54, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


class ProfileScreen extends StatelessWidget {
  final String name;
  final String nbi;
  final String email;
  final String alamat;
  final String instagram;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.nbi,
    required this.email,
    required this.alamat,
    required this.instagram,
  });

  Widget _buildProfileRow({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lightBlueColor = Colors.blue.shade50;

    return Column(
      children: [
        
        ClipPath(
          clipper: TopCurveClipper(),
          child: Container(
            height: 250,
            color: lightBlueColor,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Text(
                      'Profile',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          )
                        ],
                      ),
                      child: Icon(
                        Icons.person_outline,
                        size: 55,
                        color: Colors.blue.shade400,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        
        
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 10),
                
                _buildProfileRow(
                  child: Row(
                    children: [
                      const SizedBox(width: 40),
                      Icon(Icons.person_outline, color: Colors.blue.shade400, size: 28),
                      const SizedBox(width: 30),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                
                _buildProfileRow(
                  child: Row(
                    children: [
                      const SizedBox(width: 40),
                      Icon(Icons.phone_android_outlined, color: Colors.blue.shade400, size: 28),
                      const SizedBox(width: 30),
                      Text(
                        nbi,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                
                _buildProfileRow(
                  child: Center(
                    child: Text(
                      email,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              
                _buildProfileRow(
                  child: Row(
                    children: [
                      const SizedBox(width: 40),
                      Icon(Icons.location_on_outlined, color: Colors.blue.shade400, size: 28),
                      const SizedBox(width: 30),
                      Text(
                        alamat,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                
                _buildProfileRow(
                  child: Row(
                    children: [
                      const SizedBox(width: 40),
                      Icon(Icons.camera_alt_outlined, color: Colors.blue.shade400, size: 28),
                      const SizedBox(width: 30),
                      Text(
                        instagram,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        
        
        ClipPath(
          clipper: BottomCurveClipper(),
          child: Container(
            height: 100,
            color: lightBlueColor,
          ),
        ),
      ],
    );
  }
}


class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 40,
      size.width,
      size.height - 60,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.moveTo(0, 60);
    path.quadraticBezierTo(
      size.width / 2,
      -30,
      size.width,
      60,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
