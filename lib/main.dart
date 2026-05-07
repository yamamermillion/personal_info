import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    // ===================================
    // 5 VARIAN WARNA BIRU
    // ===================================

    const Color blue1 = Color(0xFFE3F2FD);
    const Color blue2 = Color(0xFFBBDEFB);
    const Color blue3 = Color(0xFF90CAF9);
    const Color blue4 = Color(0xFF64B5F6);
    const Color blue5 = Color(0xFF42A5F5);

    return Scaffold(
      backgroundColor: blue1,

      appBar: AppBar(
        backgroundColor: blue5,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'PERSONAL INFO',

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            children: [

              // ===================================
              // PROFILE SECTION
              // ===================================

              Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(
                    color: blue3,
                    width: 2,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    // ===================================
                    // PROFILE IMAGE
                    // GANTIKAN GAMBAR DI SINI
                    // ===================================

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),

                        border: Border.all(
                          color: blue5,
                          width: 2,
                        ),
                      ),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(13),

                        child: Image.asset(
                          'assets/pasport.jpg',

                          height: 110,
                          width: 110,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          // ===================================
                          // NAME
                          // ISI NAMA DI SINI
                          // ===================================

                          const Text(
                            'IRFAN IDELT',

                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ===================================
                          // DATE OF BIRTH
                          // ISI TARIKH LAHIR DI SINI
                          // ===================================

                          Row(
                            children: [

                              Icon(
                                Icons.cake,
                                color: blue5,
                                size: 22,
                              ),

                              const SizedBox(width: 8),

                              const Expanded(
                                child: Text(
                                  '12 JUNE 2003',

                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ===================================
                          // STATE / LOCATION
                          // ISI NEGERI DI SINI
                          // ===================================

                          Row(
                            children: [

                              Icon(
                                Icons.location_on,
                                color: blue4,
                                size: 22,
                              ),

                              const SizedBox(width: 8),

                              const Expanded(
                                child: Text(
                                  'SABAH, MALAYSIA',

                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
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

              const SizedBox(height: 25),

              // ===================================
              // CONTACT INFO TITLE
              // ===================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),

                decoration: BoxDecoration(
                  color: blue5,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: const Center(
                  child: Text(
                    'CONTACT INFO',

                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // ===================================
              // CONTACT GRID
              // ===================================

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                crossAxisSpacing: 12,
                mainAxisSpacing: 12,

                // KOTAK LEBIH KECIL & RASIONAL
                childAspectRatio: 3.2,

                children: [

                  buildContactCard(
                    icon: Icons.chat,
                    title: 'WHATSAPP',
                    subtitle: '+60 11-6120 0299',
                    color: blue2,
                  ),

                  buildContactCard(
                    icon: Icons.camera_alt,
                    title: 'INSTAGRAM',
                    subtitle: '@irfn.idlt',
                    color: blue3,
                  ),

                  buildContactCard(
                    icon: Icons.email,
                    title: 'EMAIL',
                    subtitle: 'd20231106383@siswa.upsi.edu.my',
                    color: blue4,
                  ),

                  buildContactCard(
                    icon: Icons.call,
                    title: 'CALL',
                    subtitle: '+60 11-3783 2990',
                    color: blue5,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ===================================
              // QUOTE SECTION
              // ===================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [blue1, blue3, blue5],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    Icon(
                      Icons.format_quote,
                      size: 35,
                      color: Colors.black,
                    ),

                    const SizedBox(height: 10),

                    // ===================================
                    // QUOTE / BIO
                    // ISI QUOTE DI SINI
                    // ===================================

                    const Text(
                      '"Kita punya harapan, tapi dunia kenyataan."',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===================================
  // CONTACT CARD WIDGET
  // ===================================

  Widget buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),

      decoration: BoxDecoration(
        color: color,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          // ===================================
          // ICON
          // ===================================

          Icon(
            icon,
            color: Colors.black,
            size: 28,
          ),

          const SizedBox(width: 10),

          // ===================================
          // CONTACT TEXT
          // ===================================

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // TITLE
                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 2),

                // SUBTITLE
                Text(
                  subtitle,

                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,

                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}