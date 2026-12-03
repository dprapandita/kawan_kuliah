import '../models/models.dart';

/// Isi awal aplikasi (belum ada backend, jadi disimpan di memori).
class AppData {
  static const profile = UserProfile(
    name: 'Muhammad Alhadi Fauzan',
    email: 'muhammadalhadi2007@gmail.com',
    nickname: 'Haddy123',
    semester: 3,
    university: 'Universitas Jember',
    faculty: 'Ilmu Komputer',
    major: 'Teknologi Informasi',
    hasPhoto: true,
    points: 1437,
  );

  static List<Course> seedCourses() => <Course>[
        Course(
          id: 'c1',
          name: 'Pemrograman Berbasis Web',
          sks: 3,
          lecturer: 'Pak Zarkasi',
          classRoom: 'A3.3',
          schedule: 'Senin 07:50 - 09:10',
          summary: 'Pengantar konsep dan praktik pengembangan aplikasi berbasis web.',
          documents: <CourseDocument>[
            CourseDocument(name: 'Laravel Installation', type: DocType.pdf),
            CourseDocument(name: 'Laravel Installation', type: DocType.word),
            CourseDocument(name: 'Arsitektur MVC', type: DocType.pdf),
          ],
        ),
      ];

  static List<ForumThread> seedThreads() => <ForumThread>[
        ForumThread(
          id: 't1',
          courseName: 'Kalkulus II',
          title: 'Kapan pakai substitusi pada integral?',
          body: 'Masih bingung memilih u untuk integral. Ada yang bisa bantu jelaskan langkah awalnya?',
          author: 'Nadia Putri',
          timeAgo: '10 menit lalu',
          messages: <ChatMessage>[
            ChatMessage(
              author: 'Nadia Putri',
              text: 'Teman-teman, untuk integral 2x cos(x kuadrat) dx, sebaiknya mulai dari mana ya?',
              time: '20:50',
            ),
            ChatMessage(
              author: 'Kamu',
              text: 'Coba pilih u = x kuadrat, jadi du = 2x dx. Integral berubah jadi integral cos(u) du.',
              time: '20:54',
              mine: true,
            ),
            ChatMessage(
              author: 'Nadia Putri',
              text: 'Oh, jadi hasilnya sin(x kuadrat) + C ya? Makasih, Alhadi!',
              time: '20:57',
            ),
          ],
        ),
        ForumThread(
          id: 't2',
          courseName: 'Struktur Data',
          title: 'Bedanya stack dan queue itu apa?',
          body: 'Ada contoh penerapan sehari-hari biar lebih gampang dipahami? Lagi persiapan kuis nih.',
          author: 'Rizky Pratama',
          timeAgo: '25 menit lalu',
          messages: <ChatMessage>[
            ChatMessage(author: 'Rizky Pratama', text: 'Bedanya stack dan queue itu apa ya?', time: '19:12'),
          ],
        ),
      ];

  static const faqs = <FaqItem>[
    FaqItem(
      question: 'Apa itu KawanKuliah dan siapa yang cocok menggunakannya?',
      answer:
          'KawanKuliah adalah asisten belajar berbasis AI yang terhubung dengan RPS dari mata kuliahmu. '
          'Aplikasi ini cocok untuk mahasiswa aktif yang ingin belajar mandiri secara terarah tanpa sistem belajar semalaman.',
    ),
    FaqItem(
      question: 'Bagaimana cara menambahkan mata kuliah baru?',
      answer:
          'Buka menu Mata Kuliah, tekan tombol Tambah, lalu isi nama mata kuliah, SKS, jadwal, dan semester. '
          'Setelah disimpan, mata kuliah langsung muncul di daftarmu.',
    ),
    FaqItem(
      question: 'Format file apa saja yang bisa diunggah (RPS, slide, rekaman audio)?',
      answer:
          'Kamu bisa mengunggah dokumen materi seperti RPS dan slide kuliah. Rekaman audio kuliah juga didukung '
          'dalam format .mp3, .pdf, .docx, dan .ppt.',
    ),
    FaqItem(
      question: 'Apakah ada batas ukuran file yang bisa diunggah?',
      answer:
          'Ya, ada batas ukuran per file sebesar 10 MB. Jika ukuran file lebih besar dari itu, coba kompres atau '
          'pisahkan menjadi beberapa bagian sebelum diunggah.',
    ),
    FaqItem(
      question: 'Apakah file yang saya unggah aman dan bisa dilihat orang lain?',
      answer:
          'File yang kamu unggah bersifat pribadi dan hanya bisa diakses melalui akunmu. Tidak ada pengguna lain yang dapat melihatnya.',
    ),
    FaqItem(
      question: 'Bagaimana cara mendapatkan poin dan menjaga streak harian?',
      answer:
          'Poin didapat dari hasil latihan soal, misalnya nilai 100 menghasilkan 10 poin. Streak bertambah jika kamu '
          'belajar atau mengerjakan latihan soal setiap hari berturut-turut.',
    ),
    FaqItem(
      question: 'Bagaimana cara melihat ringkasan materi sebelum kelas dimulai?',
      answer:
          'Buka Mata Kuliah, pilih mata kuliah yang diinginkan, lalu masuk ke Ringkasan Materi. Di sana tersedia '
          'konsep dasar dan istilah penting untuk pertemuan berikutnya.',
    ),
  ];

  static const materials = <StudyMaterial>[
    StudyMaterial(code: 'MATERI 01', title: 'Materi 1: Pengembangan Web', subtitle: 'Ketik untuk memilih'),
    StudyMaterial(code: 'MATERI 02', title: 'Materi 2: Pengembangan Web Lanjutan', subtitle: 'Ketik untuk memilih'),
  ];

  static const quizModels = <QuizModel>[
    QuizModel(title: 'Model Soal Flash Card', description: 'Ingat konsep lewat kartu tanya jawab.'),
    QuizModel(title: 'Model Soal Pilihan Ganda', description: 'Uji pemahaman dengan memilih jawaban.'),
    QuizModel(title: 'Model Soal Esai', description: 'Kembangkan jawaban dengan bahasamu.'),
  ];

  static const quizQuestions = <QuizQuestion>[
    QuizQuestion(
      fileName: 'index.html',
      code: '<h1>Halo, dunia!</h1>',
      question: 'Apa fungsi tag <h1> pada kode di atas?',
      options: [
        'Membuat paragraf',
        'Membuat judul utama',
        'Menambahkan tautan',
        'Menaruh Gambar',
        'Menambahkan list',
      ],
      answerIndex: 1,
      explanation:
          'Tag <h1> adalah elemen HTML yang menandai judul utama (heading tingkat tertinggi). Tag <p> untuk paragraf, '
              '<a> untuk tautan, <img> untuk gambar, dan <ul> atau <ol> untuk list.',
    ),
    QuizQuestion(
      fileName: 'tautan.html',
      code: '<a href="https://kawan.id">Kunjungi</a>',
      question: 'Tag apa yang dipakai untuk membuat tautan?',
      options: ['<p>', '<a>', '<img>', '<div>', '<span>'],
      answerIndex: 1,
      explanation: 'Tag <a> (anchor) dipakai untuk membuat tautan. Alamat tujuan ditulis pada atribut href.',
    ),
    QuizQuestion(
      fileName: 'style.css',
      code: '.card { padding: 16px; }',
      question: 'Properti CSS mana yang mengatur jarak di dalam elemen?',
      options: ['margin', 'padding', 'border', 'gap', 'spacing'],
      answerIndex: 1,
      explanation:
          'padding mengatur jarak antara isi elemen dengan tepinya, sedangkan margin mengatur jarak elemen dengan elemen lain.',
    ),
    QuizQuestion(
      fileName: 'variabel.js',
      code: "const nama = 'Alhadi';",
      question: 'Kata kunci mana yang nilainya tidak bisa diubah?',
      options: ['let', 'var', 'const', 'static', 'final'],
      answerIndex: 2,
      explanation: 'const membuat variabel yang nilainya tidak bisa diubah setelah dideklarasikan. let bisa diubah.',
    ),
    QuizQuestion(
      fileName: 'data.js',
      code: "fetch('/api/data')",
      question: 'Apa fungsi fetch pada kode di atas?',
      options: [
        'Menampilkan halaman baru',
        'Mengambil data dari server',
        'Menyimpan file ke perangkat',
        'Menutup koneksi',
        'Membuat animasi',
      ],
      answerIndex: 1,
      explanation: 'fetch dipakai untuk mengambil data dari server lewat HTTP dan mengembalikan Promise.',
    ),
  ];

  static const essayQuestions = <EssayQuestion>[
    EssayQuestion(
      code: '<h1>Judul</h1> <p>Isi paragraf</p>',
      question: 'Jelaskan perbedaan tag <h1> dan <p> dalam halaman web.',
      answerKey: 'Tag <h1> digunakan untuk judul utama, sedangkan tag <p> digunakan untuk menulis paragraf.',
      explanation:
          'Perbedaannya ada pada makna dan fungsi: <h1> menandai heading tingkat tertinggi untuk judul utama, '
          'sementara <p> membungkus paragraf teks biasa.',
    ),
    EssayQuestion(
      code: 'app/Http/Controllers/DosenController.php',
      question: 'Jelaskan peran Controller pada pola MVC di Laravel.',
      answerKey:
          'Controller menghubungkan route dari pengguna dengan Model dan View. Ia menerima permintaan, '
          'memproses data lewat Model, lalu mengembalikan View.',
      explanation:
          'Controller menjadi jembatan antara Model (data) dan View (tampilan) sehingga logika aplikasi tetap terpisah rapi.',
    ),
  ];

  static const flashCards = <FlashCard>[
    FlashCard(question: 'Apa fungsi tag <h1>?', answer: 'Menandai judul utama pada halaman web.'),
    FlashCard(question: 'Apa itu Laravel?', answer: 'Framework PHP yang memakai arsitektur MVC.'),
    FlashCard(question: 'Apa kepanjangan MVC?', answer: 'Model, View, Controller.'),
    FlashCard(question: 'Apa fungsi route di Laravel?', answer: 'Menghubungkan URL dengan controller.'),
    FlashCard(question: 'Apa itu migration?', answer: 'Skrip untuk membuat dan mengubah struktur tabel database.'),
  ];

  static const ringkasanText =
      'Pengembangan web bukan sekadar menulis baris kode di balik layar, melainkan seni menyatukan logika, estetika, '
      'dan kecepatan agar sebuah ide bisa diakses siapa saja dari mana saja. Di sisi front-end, desainer dan '
      'pengembang meracik tata letak, warna, serta interaksi yang terasa mulus di jari pengguna—baik di layar ponsel '
      'mungil maupun monitor lebar. Sementara itu, back-end bekerja sunyi seperti mesin di ruang bawah tanah: mengatur '
      'basis data, memvalidasi autentikasi, dan memastikan setiap klik menghasilkan respons yang tepat dan aman.\n\n'
      'Seiring waktu, web berkembang dari halaman statis yang kaku menjadi aplikasi dinamis yang terasa hidup, instan, '
      'dan adaptif. Kunci dari pengembangan web yang baik sering kali bukan pada seberapa rumit tumpukan teknologinya, '
      'melainkan pada kejelasan alur, aksesibilitas bagi semua orang, serta fondasi yang rapi agar mudah dirawat saat '
      'proyek tumbuh besar.';

  static const leaderboardGlobal = <LeaderboardEntry>[
    LeaderboardEntry(name: 'Nadia Putri', faculty: 'Fakultas Ilmu Komputer', points: 246),
    LeaderboardEntry(name: 'Rizky Pratama', faculty: 'Fakultas Teknik', points: 246),
    LeaderboardEntry(name: 'Aulia Rahma', faculty: 'Fakultas Ilmu Komputer', points: 234),
    LeaderboardEntry(name: 'Aditya Pratama', faculty: 'Fakultas Ekonomi', points: 234),
    LeaderboardEntry(name: 'Nadia Kusuma', faculty: 'Fakultas Ilmu Komputer', points: 234),
    LeaderboardEntry(name: 'Raka Wijaya', faculty: 'Fakultas Teknik', points: 230),
    LeaderboardEntry(name: 'Salsabila Putri', faculty: 'Fakultas Ilmu Komputer', points: 226),
    LeaderboardEntry(name: 'Bagas Saputra', faculty: 'Fakultas MIPA', points: 226),
    LeaderboardEntry(name: 'Aulia Rahmawati', faculty: 'Fakultas Ekonomi', points: 224),
    LeaderboardEntry(name: 'Dimas Nugraha', faculty: 'Fakultas Ilmu Komputer', points: 222),
  ];

  static const leaderboardUniversity = <LeaderboardEntry>[
    LeaderboardEntry(name: 'Clara Oktaviani', faculty: 'Fakultas Hukum', points: 262),
    LeaderboardEntry(name: 'Fajar Nugroho', faculty: 'Fakultas Teknik', points: 248),
    LeaderboardEntry(name: 'Khaira Laraswati', faculty: 'Fakultas Ilmu Komputer', points: 246),
    LeaderboardEntry(name: 'Reza Mahendra', faculty: 'Fakultas MIPA', points: 244),
    LeaderboardEntry(name: 'Putri Maharani', faculty: 'Fakultas Ekonomi', points: 240),
    LeaderboardEntry(name: 'Iffah Ramadhan', faculty: 'Fakultas Ilmu Komputer', points: 238),
    LeaderboardEntry(name: 'Tiara Puspita', faculty: 'Fakultas Psikologi', points: 238),
    LeaderboardEntry(name: 'Kevin Gunawan', faculty: 'Fakultas Teknik', points: 236),
    LeaderboardEntry(name: 'Zahra Amelia', faculty: 'Fakultas Ilmu Komputer', points: 234),
    LeaderboardEntry(name: 'Bayu Setiawan', faculty: 'Fakultas MIPA', points: 230),
  ];

  static const leaderboardFaculty = <LeaderboardEntry>[
    LeaderboardEntry(name: 'Ilham Pratama', faculty: 'Fakultas Ilmu Komputer', points: 244),
    LeaderboardEntry(name: 'Ain Suhada', faculty: 'Fakultas Ilmu Komputer', points: 240),
    LeaderboardEntry(name: 'Hanif Prabasta', faculty: 'Fakultas Ilmu Komputer', points: 240),
    LeaderboardEntry(name: 'Aka Sahadi', faculty: 'Fakultas Ilmu Komputer', points: 238),
    LeaderboardEntry(name: 'Rendy Wibisono', faculty: 'Fakultas Ilmu Komputer', points: 236),
    LeaderboardEntry(name: 'Yoga Pratama', faculty: 'Fakultas Ilmu Komputer', points: 232),
    LeaderboardEntry(name: 'Bima Santoso', faculty: 'Fakultas Ilmu Komputer', points: 230),
    LeaderboardEntry(name: 'Citra Lestari', faculty: 'Fakultas Ilmu Komputer', points: 228),
  ];

  static const leaderboardMajor = <LeaderboardEntry>[
    LeaderboardEntry(name: 'Hafid Prasetya', faculty: 'Teknologi Informasi', points: 238),
    LeaderboardEntry(name: 'Aka Sahadi', faculty: 'Teknologi Informasi', points: 236),
    LeaderboardEntry(name: 'Citra Lestari', faculty: 'Teknologi Informasi', points: 234),
    LeaderboardEntry(name: 'Teguh Prasetyo', faculty: 'Teknologi Informasi', points: 230),
    LeaderboardEntry(name: 'Bintang Royhan', faculty: 'Teknologi Informasi', points: 228),
    LeaderboardEntry(name: 'Setiawan Wibisono', faculty: 'Teknologi Informasi', points: 226),
    LeaderboardEntry(name: 'Icha Serli', faculty: 'Teknologi Informasi', points: 222),
    LeaderboardEntry(name: 'Lucky Aditya', faculty: 'Teknologi Informasi', points: 220),
  ];

  static const notifications = <AppNotification>[
    AppNotification(
      title: 'Pengingat Belajar',
      body: 'Jadwal Perkuliahan Anda 15 menit lagi. Jangan lupa siapkan bahan belajarmu!',
      time: 'Baru saja',
    ),
    AppNotification(
      title: 'Latihan Soal Selesai',
      body: 'Hasil latihan PWEB kamu sudah keluar. Buka pembahasan untuk melihat jawaban yang benar.',
      time: '2 jam lalu',
    ),
  ];
}
