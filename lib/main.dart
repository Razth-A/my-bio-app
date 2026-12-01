import 'package:flutter/material.dart';

class ProfilDiri {
  final String nama;
  final String julukan;
  final String bio;
  final String fotoUrl;
  final List<String> daftarHobi;
  final String npm;
  final String prodi;
  final String kampus;
  final String asalKota;
  final String website;
  final String linkedin;
  final List<String> techStack;

  const ProfilDiri({
    required this.nama,
    required this.julukan,
    required this.bio,
    required this.fotoUrl,
    required this.daftarHobi,
    required this.npm,
    required this.prodi,
    required this.kampus,
    required this.asalKota,
    required this.website,
    required this.linkedin,
    required this.techStack,
  });
}

void main() {
  runApp(const AplikasiPortofolio());
}

class AplikasiPortofolio extends StatefulWidget {
  const AplikasiPortofolio({super.key});

  @override
  State<AplikasiPortofolio> createState() => _AplikasiPortofolioState();
}

class _AplikasiPortofolioState extends State<AplikasiPortofolio> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portofolio Ezra Athapaska',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: isDarkMode ? Brightness.dark : Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: HalamanUtama(
        isDarkMode: isDarkMode,
        onToggleTheme: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HalamanUtama({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final ProfilDiri dataSaya = const ProfilDiri(
    nama: "Ezra Athapaska",
    julukan: "Cyber Security Student & Full-Stack Developer",
    bio:
        "Halo! Saya mahasiswa D4 Rekayasa Keamanan Siber di Politeknik Negeri Cilacap. "
        "Saya tertarik pada pengembangan aplikasi web & mobile, pemrograman, serta "
        "mempelajari cara menjaga sistem dan data digital agar tetap aman.",
    fotoUrl: "https://ui-avatars.com/api/?name=Ezra+Athapaska&background=00796B&color=fff&size=256&bold=true",
    daftarHobi: [
      "Web & Mobile Dev",
      "Cyber Security",
      "Jaringan Komputer",
      "UI/UX Design",
      "Music Production",
    ],
    npm: "260109009",
    prodi: "D4 Rekayasa Keamanan Siber",
    kampus: "Politeknik Negeri Cilacap",
    asalKota: "Cilacap, Jawa Tengah",
    website: "https://porto-ezra.netlify.app/",
    linkedin: "linkedin.com/in/ezra-athapaska",
    techStack: [
      "HTML & CSS",
      "JavaScript",
      "TypeScript",
      "PHP",
      "C++",
      "Java",
      "React & React Native",
      "Laravel",
      "Tailwind CSS",
      "Bootstrap",
      "MySQL",
    ],
  );

  int jumlahApresiasi = 0;
  bool isAvailable = true;
  int indexMotto = 0;

  final daftarMotto = [
    {
      "judul": "Security First Mindset",
      "isi": "Membangun aplikasi bukan cuma soal fitur jalan, tapi juga memastikan data dan sistem tetap aman.",
      "warna": Colors.teal,
    },
    {
      "judul": "Clean Code & Modern UI",
      "isi": "Kombinasi logika backend yang solid dan antarmuka responsif menciptakan pengalaman pengguna terbaik.",
      "warna": Colors.indigo,
    },
    {
      "judul": "Continuous Learning",
      "isi": "Terus eksplorasi teknologi baru dari web, mobile Flutter, hingga keamanan siber tahap demi tahap.",
      "warna": Colors.deepOrange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final mottoAktif = daftarMotto[indexMotto];
    final Color warnaMotto = mottoAktif["warna"] as Color;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Portofolio Ezra",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? "Mode Terang" : "Mode Gelap",
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    ClipOval(
                      child: Image.network(
                        dataSaya.fotoUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 100,
                            height: 100,
                            color: Theme.of(context)
                                .colorScheme
                                .primaryContainer,
                            alignment: Alignment.center,
                            child: Text(
                              "EA",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      dataSaya.nama,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dataSaya.julukan,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${dataSaya.prodi} • ${dataSaya.asalKota}",
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    ActionChip(
                      avatar: Icon(
                        Icons.circle,
                        size: 12,
                        color: isAvailable ? Colors.green : Colors.orange,
                      ),
                      label: Text(
                        isAvailable
                            ? "Siap Berkolaborasi"
                            : "Sedang Fokus Kuliah & Ngoding",
                      ),
                      onPressed: () {
                        setState(() {
                          isAvailable = !isAvailable;
                        });
                      },
                    ),
                    const Divider(height: 30),
                    Text(
                      dataSaya.bio,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Hobi & Bidang Minat",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: dataSaya.daftarHobi.map((hobi) {
                return Chip(
                  avatar: const Icon(Icons.bolt, size: 16),
                  label: Text(hobi),
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .primaryContainer,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    jumlahApresiasi++;
                  });
                },
                icon: const Icon(Icons.thumb_up),
                label: Text("Beri Apresiasi ($jumlahApresiasi)"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              "Identitas Akademik & Kontak",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.badge_outlined),
                    title: const Text("NPM & Program Studi"),
                    subtitle: Text("${dataSaya.npm} — ${dataSaya.prodi}"),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.school_outlined),
                    title: const Text("Perguruan Tinggi"),
                    subtitle: Text(dataSaya.kampus),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text("Website Portofolio"),
                    subtitle: Text(dataSaya.website),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.work_outline),
                    title: const Text("LinkedIn"),
                    subtitle: Text(dataSaya.linkedin),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Tech Stack",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: dataSaya.techStack.map((tech) {
                return Chip(
                  label: Text(tech),
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .secondaryContainer,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              "Prinsip & Fokus Belajar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 3,
              color: warnaMotto.withValues(alpha: 0.14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: warnaMotto, width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.security, color: warnaMotto),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            mottoAktif["judul"] as String,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: warnaMotto,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      mottoAktif["isi"] as String,
                      style: const TextStyle(fontSize: 14, height: 1.4),
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.tonalIcon(
                        onPressed: () {
                          setState(() {
                            indexMotto = (indexMotto + 1) % daftarMotto.length;
                          });
                        },
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text("Ganti Fokus & Warna"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
