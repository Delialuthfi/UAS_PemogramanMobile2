import '../models/article.dart';
import '../models/video.dart';
import '../models/consultation.dart';
import '../models/child.dart';
import '../models/development_note.dart';

class DummyData {
  static List<Article> getArticles() {
    return [
      Article(
        id: '1',
        title: 'Memahami Tahap Perkembangan Bayi 0-2 Tahun',
        description:
            'Panduan lengkap untuk memahami setiap milestone perkembangan bayi Anda',
        content:
            '''Pada usia 0-2 tahun, bayi mengalami pertumbuhan dan perkembangan yang sangat pesat. Ini adalah periode kritis di mana fondasi untuk pembelajaran dan perkembangan sosial-emosional dibangun.

PERKEMBANGAN FISIK:
- Bulan 1-3: Bayi mulai mengikuti objek dengan mata, tersenyum sosial, dan membuat bunyi vokal
- Bulan 4-6: Mulai berguling, menjangkau objek, dan tertawa
- Bulan 7-9: Merangkak, duduk tanpa bantuan, dan memahami kata-kata sederhana
- Bulan 10-12: Berdiri dengan bantuan, meniru gerakan, mengatakan kata-kata pertama
- 13-24 bulan: Berjalan, berlari, memanjat, dan berbicara dalam kalimat sederhana

PERKEMBANGAN KOGNITIF:
Bayi belajar melalui eksplorasi sensorik. Mereka mulai memahami sebab-akibat, permanensi objek, dan mulai berpura-pura bermain.

PERKEMBANGAN SOSIAL-EMOSIONAL:
Bayi mengembangkan ikatan dengan pengasuh, menunjukkan preferensi, dan mulai memahami emosi.

TIPS UNTUK ORANGTUA:
1. Berikan stimulasi melalui permainan yang aman
2. Berbicara dan bernyanyi kepada bayi Anda
3. Beri kesempatan untuk eksplorasi yang aman
4. Ciptakan rutinitas yang konsisten
5. Responsif terhadap kebutuhan bayi''',
        author: 'dr. Siti Nurhaliza, Sp.A',
        ageCategories: ['0-2 Tahun'],
        category: 'Perkembangan',
        publishedDate: DateTime.now().subtract(Duration(days: 5)),
        imageUrl: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&h=400&fit=crop',
        readingTime: 8,
      ),
      Article(
        id: '2',
        title: 'Tanda-tanda Perkembangan Normal Anak Usia 3-5 Tahun',
        description:
            'Mengenali tanda-tanda perkembangan normal dan kapan perlu konsultasi ke dokter',
        content:
            '''Usia 3-5 tahun adalah masa yang penting untuk perkembangan sosial, emosional, dan kognitif anak. Pada periode ini, anak mulai mengembangkan identitas diri dan hubungan dengan teman sebaya.

PERKEMBANGAN FISIK:
- Koordinasi motorik kasar semakin baik (melompat, berlari, bersepeda)
- Kemampuan motorik halus meningkat (menggambar, memegang pensil)
- Kemampuan toilet training terbentuk
- Tinggi dan berat badan terus bertambah

PERKEMBANGAN BAHASA:
- Kosakata terus bertambah (hingga 1000+ kata)
- Dapat membentuk kalimat 4-5 kata
- Mulai bertanya "mengapa"
- Dapat menceritakan pengalaman mereka

PERKEMBANGAN SOSIAL:
- Mulai bermain dengan teman sebaya
- Memahami konsep kepemilikan ("milikku")
- Menunjukkan empati dasar
- Ingin menyenangkan orang lain

PERKEMBANGAN KOGNITIF:
- Pemikiran konkret dan egosentris
- Imajinasi berkembang pesat
- Memahami hubungan sebab-akibat sederhana
- Minat terhadap cerita dan buku

KAPAN BERKONSULTASI DENGAN DOKTER:
1. Tidak ada perkembangan bahasa sama sekali
2. Tidak bisa mengerti perintah sederhana
3. Tidak menunjukkan minat bermain dengan teman
4. Kesulitan motorik yang signifikan
5. Perilaku yang sangat agresif atau pasif''',
        author: 'Psikolog Anak - Ibu Dr. Rina Wijaya',
        ageCategories: ['3-5 Tahun'],
        category: 'Perkembangan',
        publishedDate: DateTime.now().subtract(Duration(days: 3)),
        imageUrl: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=600&h=400&fit=crop',
        readingTime: 10,
      ),
      Article(
        id: '3',
        title: 'Parenting Positif: Cara Efektif Mengatasi Tantrum Anak',
        description:
            'Strategi parenting positif untuk menangani tantrum anak dengan tenang dan efektif',
        content:
            '''Tantrum adalah fase normal dalam perkembangan anak, terutama pada usia 2-4 tahun. Ini adalah cara anak mengekspresikan frustrasi ketika mereka tidak dapat mengkomunikasikan kebutuhan mereka.

MEMAHAMI PENYEBAB TANTRUM:
1. Kebutuhan fisik (lapar, lelah, panas)
2. Keinginan yang tidak terpenuhi
3. Kesulitan beradaptasi dengan perubahan
4. Terlalu banyak stimulasi
5. Pencarian perhatian

STRATEGI PENCEGAHAN:
1. Pertahankan rutinitas yang konsisten
2. Berikan pilihan terbatas kepada anak
3. Jangan biarkan anak sangat lapar atau kelelahan
4. Persiapkan anak untuk transisi
5. Berikan perhatian positif secara teratur

CARA MENANGANI TANTRUM:
1. Tetap tenang dan jangan mencoret anak
2. Pastikan anak dalam tempat yang aman
3. Hindari negosiasi atau memberi hadiah
4. Validasi perasaan mereka ("Saya lihat kamu sedih")
5. Tunggu tantrum berakhir, kemudian bicarakan
6. Konsisten dengan batasan yang telah ditetapkan

TIPS PARENTING POSITIF:
- Jelaskan aturan dengan jelas sebelumnya
- Gunakan "jika-maka" bukan "tidak boleh"
- Pujilah perilaku baik secara spesifik
- Modelkan cara mengelola emosi
- Ajarkan strategi menenangkan diri (bernafas dalam)

WAKTU UNTUK KHAWATIR:
- Tantrum sangat jarang terjadi setelah usia 5 tahun
- Tantrum disertai dengan perilaku melukai diri
- Tantrum tidak bereaksi terhadap strategi keamanan''',
        author: 'Prof. Bambang Sutrisno, Psikolog Klinis',
        ageCategories: ['3-5 Tahun', '6-10 Tahun'],
        category: 'Parenting Positif',
        publishedDate: DateTime.now().subtract(Duration(days: 2)),
        imageUrl: 'https://images.unsplash.com/photo-1476703993599-0035a21b17a9?w=600&h=400&fit=crop',
        readingTime: 7,
      ),
      Article(
        id: '4',
        title: 'Stimulasi Perkembangan Otak Anak Sejak Dini',
        description:
            'Aktivitas dan permainan yang tepat untuk mengoptimalkan perkembangan kognitif anak',
        content:
            '''Stimulasi dini memiliki peran penting dalam perkembangan otak anak. Penelitian menunjukkan bahwa 90% perkembangan otak terjadi sebelum usia 5 tahun.

PENTINGNYA STIMULASI DINI:
- Meningkatkan koneksi saraf di otak
- Meningkatkan kemampuan belajar
- Mengembangkan kreativitas dan imajinasi
- Meningkatkan kepercayaan diri
- Mencegah keterlambatan perkembangan

STIMULASI UNTUK BAYI (0-12 BULAN):
1. Sensori: Gunakan mainan dengan tekstur dan suara berbeda
2. Gerakan: Ajak bayi bergerak, bermain "peek-a-boo"
3. Berbicara: Ceritakan semua aktivitas sehari-hari
4. Musik: Dengarkan musik bersama, nyanyikan lagu
5. Kontak sosial: Bermain dan tersenyum bersama

STIMULASI UNTUK BALITA (1-3 TAHUN):
1. Permainan Tanya Jawab: Tanyakan bentuk, warna, nama benda
2. Bermain Peran: Bermain memasak, dokter-dokteran
3. Membangun: Mainan blok, puzzle sederhana
4. Melukis: Melukis dengan jari atau sikat
5. Membaca: Buku bergambar, cerita sederhana

STIMULASI UNTUK ANAK 3-5 TAHUN:
1. Permainan Kognitif: Susun puzzle, kenali angka
2. Aktivitas Kreatif: Melukis, membentuk dengan tanah liat
3. Permainan Gerak: Menari, berlari, melompat
4. Bermain Sosial: Bermain dengan teman sebaya
5. Eksplorasi: Pengamatan alam, percobaan sederhana

TIPS EFEKTIF:
- Buat aktivitas menyenangkan dan tidak memaksa
- Konsisten dengan jadwal bermain
- Libatkan keluarga dalam stimulasi
- Berikan pujian untuk usaha, bukan hanya hasil
- Sesuaikan dengan minat anak''',
        author: 'dr. Hendra Kusuma, Sp.A',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Stimulasi',
        publishedDate: DateTime.now().subtract(Duration(days: 1)),
        imageUrl: 'https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=600&h=400&fit=crop',
        readingTime: 12,
      ),
      Article(
        id: '5',
        title: 'Kesehatan Gigi Anak Sejak Usia Dini',
        description:
            'Tips menjaga kesehatan gigi anak dan mencegah karies sejak dini',
        content:
            '''Kesehatan gigi anak dimulai sejak gigi pertama tumbuh. Perawatan gigi yang baik pada masa kanak-kanak penting untuk kesehatan jangka panjang.

KAPAN GIGI MULAI TUMBUH:
- Gigi pertama biasanya muncul pada usia 6-8 bulan
- Pada usia 3 tahun, anak sudah memiliki 20 gigi susu
- Gigi permanen mulai tumbuh pada usia 6-7 tahun

PERAWATAN GIGI SEJAK BAYI:
1. Sebelum gigi tumbuh: Bersihkan gusi dengan kain lembut
2. Saat gigi tumbuh: Berikan mainan gigitan yang dingin
3. Hindari botol susu sebelum tidur yang berisi susu/jus
4. Mulai menyikat gigi saat gigi pertama muncul

CARA MENYIKAT GIGI ANAK:
- Gunakan sikat gigi lembut dan ukuran kecil
- Gunakan pasta gigi khusus anak (tanpa fluoride untuk <2 tahun)
- Sikat 2 kali sehari (pagi dan malam)
- Teknik: Gerakkan sikat lembut dengan gerakan melingkar
- Durasi: 2 menit setiap kali menyikat

PENCEGAHAN KARIES:
1. Batasi makanan manis dan minuman bergula
2. Jangan biasakan anak dengan minuman manis
3. Ajarkan anak minum air putih
4. Berikan makanan sehat (sayur, buah, kalsium)
5. Hindari makanan lengket yang sulit dibersihkan

KUNJUNGAN KE DOKTER GIGI:
- Pertama kali pada usia 1 tahun atau saat gigi pertama tumbuh
- Kunjungan reguler setiap 6 bulan
- Fluoridasi dan pembersihan profesional sesuai saran dokter

TANDA MASALAH GIGI:
- Gigi berlubang atau berwarna cokelat
- Bengkak atau kemerahan pada gusi
- Bau mulut yang tidak normal
- Anak mengeluh sakit gigi

TIPS UNTUK MEMBUAT ANAK SUKA MENYIKAT GIGI:
1. Gunakan sikat gigi dengan karakter favorit anak
2. Buat menyikat gigi menjadi menyenangkan
3. Sikat gigi bersama sebagai contoh
4. Puji usaha anak
5. Gunakan lagu untuk membantu durasi penyikatan''',
        author: 'drg. Maya Sari, Sp. Ped',
        ageCategories: ['0-2 Tahun', '3-5 Tahun'],
        category: 'Kesehatan',
        publishedDate: DateTime.now(),
        imageUrl: 'https://images.unsplash.com/photo-1489710437720-ebb67ec84dd2?w=600&h=400&fit=crop',
        readingTime: 6,
      ),
      Article(
        id: '6',
        title: 'Nutrisi Optimal untuk Pertumbuhan Anak',
        description:
            'Panduan nutrisi lengkap untuk mendukung pertumbuhan dan perkembangan anak',
        content:
            '''Nutrisi yang tepat adalah fondasi untuk pertumbuhan dan perkembangan optimal anak. Kebutuhan nutrisi bervariasi sesuai usia dan tahap perkembangan.

KEBUTUHAN NUTRISI DASAR:
- Protein: Untuk pertumbuhan dan perbaikan jaringan
- Karbohidrat: Untuk energi
- Lemak: Untuk perkembangan otak dan penyerapan vitamin
- Vitamin dan mineral: Untuk kesehatan dan imunitas

NUTRISI UNTUK BAYI (0-6 BULAN):
- ASI eksklusif adalah pilihan terbaik
- Mengandung semua nutrisi yang dibutuhkan
- Mengandung antibodi untuk imunitas
- Mudah dicerna

NUTRISI UNTUK BAYI (6-12 BULAN):
Mulai makanan pendamping:
1. Buah: Alpukat, pisang, papaya
2. Sayur: Brokoli, wortel, labu
3. Serealia: Nasi, gandum
4. Protein: Telur, daging, ikan

NUTRISI UNTUK BALITA (1-3 TAHUN):
Kebutuhan: 1000-1400 kalori per hari
- Susu: 500 mL per hari (lanjutkan ASI jika mungkin)
- Protein: 13-14 g per hari (daging, telur, kacang)
- Sayur dan buah: 100-200 g per hari
- Serealia: 100-150 g per hari

NUTRISI UNTUK ANAK (3-5 TAHUN):
Kebutuhan: 1200-1600 kalori per hari
- Tiga porsi sayuran per hari
- Dua porsi buah per hari
- Protein dari berbagai sumber
- Susu 600-800 mL per hari

MAKANAN YANG HARUS DIHINDARI:
- Makanan dengan gula berlebih
- Makanan berkolesterol tinggi
- Makanan dengan pengawet dan pewarna buatan
- Makanan yang mudah tersedak (untuk <4 tahun)
- Madu untuk bayi <1 tahun

TIPS MAKAN SEHAT:
1. Biasakan makan bersama keluarga
2. Berikan contoh makan sehat
3. Jangan memaksa anak makan
4. Jadikan waktu makan menyenangkan
5. Ajarkan anak mengenal macam-macam makanan''',
        author: 'dr. Dewi Rahayu, Ahli Gizi',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Kesehatan',
        publishedDate: DateTime.now().subtract(Duration(days: 4)),
        imageUrl: 'https://images.unsplash.com/photo-1565538810643-b5bdb714032a?w=600&h=400&fit=crop',
        readingTime: 11,
      ),
      Article(
        id: '7',
        title: 'Vaksinasi Anak: Jadwal dan Pentingnya',
        description:
            'Panduan lengkap tentang vaksinasi anak dan manfaatnya untuk kesehatan',
        content:
            '''Vaksinasi adalah salah satu cara paling efektif untuk melindungi anak dari penyakit yang dapat dicegah. Program vaksinasi yang lengkap adalah investasi terbaik untuk kesehatan anak.

MANFAAT VAKSINASI:
1. Melindungi dari penyakit berbahaya
2. Mencegah penyebaran penyakit menular
3. Membangun kekebalan komunitas
4. Mengurangi komplikasi penyakit
5. Mengurangi kematian bayi dan anak

VAKSIN DASAR UNTUK BAYI (0-12 BULAN):
- Hepatitis B: 0, 1, 6 bulan
- Polio: 2, 3, 4, 18 bulan
- DPT: 2, 3, 4, 18 bulan
- Pneumokokus: 2, 3, 4, 12-15 bulan
- Rotavirus: 2, 3, 4 bulan

VAKSIN UNTUK BALITA:
- MMR (campak, gondong, rubella): 12-15 bulan, 18-24 bulan
- Varisela (cacar air): 12-15 bulan
- Tifoid: 2-3 tahun
- Hepatitis A: 18-24 bulan

VAKSIN UNTUK ANAK SEKOLAH:
- Booster DPT: 5-7 tahun
- Booster Polio: 5-7 tahun
- Japanese Encephalitis: 12-24 bulan
- Influenza: Tahunan

EFEK SAMPING YANG NORMAL:
- Demam ringan
- Bengkak di tempat suntik
- Rewel atau mudah tidur
- Hilang selera makan
(Biasanya hilang dalam 1-2 hari)

EFEK SAMPING YANG PERLU PERHATIAN:
- Demam tinggi (>39°C)
- Alergi (pembengkakan wajah, kesulitan bernafas)
- Kejang
- Ruam yang luas

TIPS SEBELUM DAN SESUDAH VAKSINASI:
1. Pastikan anak sehat (tidak sedang sakit)
2. Berikan makanan bergizi sebelum vaksin
3. Minum air putih yang cukup
4. Kompres dengan es jika ada pembengkakan
5. Paracetamol jika diperlukan untuk demam
6. Hindari aktivitas berat setelah vaksinasi''',
        author: 'dr. Siti Nurhaliza, Sp.A',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Kesehatan',
        publishedDate: DateTime.now().subtract(Duration(days: 6)),
        imageUrl: 'https://images.unsplash.com/photo-1612531386530-97286d97c2d2?w=600&h=400&fit=crop',
        readingTime: 10,
      ),
      Article(
        id: '8',
        title: 'Cara Mengajarkan Anak Membaca',
        description:
            'Metode efektif untuk membantu anak belajar membaca dengan menyenangkan',
        content:
            '''Membaca adalah keterampilan fundamental yang membuka pintu ke dunia pengetahuan. Mengajarkan anak membaca harus dilakukan dengan cara yang menyenangkan dan tanpa paksaan.

TANDA ANAK SIAP BELAJAR MEMBACA:
- Berusia minimal 4-5 tahun
- Tertarik pada buku dan cerita
- Dapat fokus selama 10-15 menit
- Memahami bahwa cerita memiliki awal dan akhir
- Mengenal huruf-huruf dasar

METODE PENGAJARAN MEMBACA:
1. Metode Fonik: Belajar bunyi setiap huruf
2. Metode Whole Word: Menghafal kata utuh
3. Metode Kombinasi: Menggabungkan kedua metode

LANGKAH PENGAJARAN:
1. Mulai dengan pengenalan huruf A-Z
2. Ajarkan bunyi setiap huruf
3. Kombinasikan bunyi menjadi suku kata
4. Gabungkan suku kata menjadi kata
5. Gabungkan kata menjadi kalimat sederhana

AKTIVITAS YANG MENYENANGKAN:
1. Membaca bersama setiap hari
2. Menunjukkan huruf di mana-mana (di jalan, di toko)
3. Bermain dengan kartu huruf
4. Membuat cerita dengan gambar
5. Membiarkan anak memilih buku favorit

BUKU YANG COCOK UNTUK ANAK:
- Buku dengan gambar besar dan cerita singkat
- Buku dengan huruf besar dan jelas
- Buku tentang hal-hal yang dikenal anak
- Buku dengan karakter favorit anak

TIPS PENTING:
1. Jangan memaksa jika anak tidak tertarik
2. Biarkan anak belajar dengan kecepatan mereka
3. Berikan pujian untuk usaha, bukan hanya hasil
4. Fokus pada kesenangan, bukan kesempurnaan
5. Baca berulang kali cerita favorit anak

TANDA ANAK MEMILIKI KESULITAN MEMBACA:
- Usia 6+ tahun masih kesulitan mengenal huruf
- Kesulitan mengingat huruf dan bunyinya
- Membingungkan huruf yang mirip (b dan d)
- Kesulitan memahami apa yang dibaca
(Konsultasikan dengan guru atau ahli jika ada kekhawatiran)''',
        author: 'Guru Pendidikan - Ibu Siti Muthiah',
        ageCategories: ['3-5 Tahun', '6-10 Tahun'],
        category: 'Stimulasi',
        publishedDate: DateTime.now().subtract(Duration(days: 7)),
        imageUrl: 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=600&h=400&fit=crop',
        readingTime: 9,
      ),
      Article(
        id: '9',
        title: 'Mengenali dan Mengelola Emosi Anak Sejak Dini',
        description:
            'Panduan membantu anak memahami dan mengekspresikan emosi dengan sehat',
        content:
            '''Kecerdasan emosional adalah kemampuan penting yang perlu dikembangkan sejak dini. Anak yang memiliki kecerdasan emosional baik akan lebih sukses dalam kehidupan sosial dan akademis.

MENGAPA KECERDASAN EMOSIONAL PENTING:
- Membantu anak memahami perasaan mereka
- Meningkatkan kemampuan bersosialisasi
- Mengurangi perilaku agresif
- Meningkatkan fokus dan konsentrasi
- Membangun hubungan yang sehat

EMOSI DASAR YANG PERLU DIKENALI:
1. Senang/Gembira
2. Sedih
3. Marah
4. Takut
5. Kaget
6. Jijik/Tidak suka

CARA MENGAJARKAN ANAK MENGENALI EMOSI:
1. Beri nama pada emosi ("Sepertinya kamu sedang marah")
2. Validasi perasaan mereka ("Wajar kalau kamu sedih")
3. Gunakan buku cerita tentang emosi
4. Bermain dengan kartu ekspresi wajah
5. Tanyakan perasaan anak secara rutin

STRATEGI MENGELOLA EMOSI:
- Teknik pernapasan dalam
- Menghitung sampai 10
- Menggunakan "sudut tenang"
- Menggambar atau menulis perasaan
- Pelukan atau aktivitas fisik

TIPS UNTUK ORANG TUA:
1. Jadilah contoh dalam mengelola emosi
2. Jangan menyepelekan perasaan anak
3. Berikan ruang untuk mengekspresikan emosi
4. Hindari menghukum ekspresi emosi
5. Ajarkan solusi, bukan menekan perasaan''',
        author: 'Psikolog Anak - Ibu Anita Kusuma',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Emosi',
        publishedDate: DateTime.now().subtract(Duration(days: 8)),
        imageUrl: 'https://images.unsplash.com/photo-1544776193-352d25ca82cd?w=600&h=400&fit=crop',
        readingTime: 8,
      ),
      Article(
        id: '10',
        title: 'Mindful Parenting: Hadir Sepenuhnya untuk Anak',
        description:
            'Teknik mindfulness untuk menjadi orang tua yang lebih sabar dan penuh perhatian',
        content:
            '''Mindful parenting adalah praktik mengasuh dengan kesadaran penuh, hadir di saat ini, dan merespons anak dengan bijaksana tanpa reaktif.

APA ITU MINDFUL PARENTING:
- Hadir sepenuhnya saat bersama anak
- Mendengarkan dengan penuh perhatian
- Merespons bukan bereaksi
- Menerima tanpa menghakimi
- Berbelas kasih pada diri sendiri dan anak

MANFAAT MINDFUL PARENTING:
1. Mengurangi stress pengasuhan
2. Meningkatkan hubungan orang tua-anak
3. Mengurangi konflik dalam keluarga
4. Membantu anak mengembangkan regulasi emosi
5. Meningkatkan kesejahteraan mental keluarga

PRAKTIK MINDFULNESS UNTUK ORANG TUA:
1. Meditasi pagi 5-10 menit
2. Bernapas dalam sebelum merespons
3. Pause sebelum bereaksi saat frustrasi
4. Fokus pada satu aktivitas saat bersama anak
5. Refleksi di akhir hari

TEKNIK MINDFUL SAAT BERSAMA ANAK:
- Bermain tanpa gadget
- Kontak mata saat berbicara
- Mendengarkan sampai anak selesai berbicara
- Mengamati tanpa menghakimi
- Menikmati momen kecil bersama

MENGATASI TANTANGAN:
- Ketika lelah: Izinkan diri istirahat
- Ketika marah: Ambil jeda sebelum bertindak
- Ketika overwhelmed: Fokus pada satu hal
- Ketika bersalah: Praktikkan self-compassion

LATIHAN MINDFULNESS BERSAMA ANAK:
1. Pernapasan balon (tarik napas, bayangkan balon mengembang)
2. Body scan sederhana
3. Mindful eating (makan dengan kesadaran)
4. Jalan-jalan mindful di alam
5. Gratitude practice sebelum tidur''',
        author: 'Mindfulness Coach - Ibu Dr. Sarah Putri',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Mindful',
        publishedDate: DateTime.now().subtract(Duration(days: 9)),
        imageUrl: 'https://images.unsplash.com/photo-1491013516836-7db643ee125a?w=600&h=400&fit=crop',
        readingTime: 10,
      ),
      Article(
        id: '11',
        title: 'Mengatasi Kecemasan Anak di Sekolah Baru',
        description:
            'Strategi membantu anak beradaptasi dan mengatasi rasa cemas saat memasuki sekolah baru',
        content:
            '''Transisi ke sekolah baru bisa menjadi pengalaman yang menakutkan bagi anak. Dengan dukungan yang tepat, orang tua dapat membantu anak menghadapi kecemasan ini.

TANDA ANAK MENGALAMI KECEMASAN:
- Menolak pergi ke sekolah
- Sakit perut atau sakit kepala sebelum sekolah
- Mimpi buruk tentang sekolah
- Menjadi lebih pendiam atau rewel
- Sulit tidur

PERSIAPAN SEBELUM HARI PERTAMA:
1. Kunjungi sekolah bersama anak
2. Bertemu guru sebelumnya jika mungkin
3. Praktikkan rutinitas sekolah
4. Baca buku tentang sekolah baru
5. Bicara tentang apa yang akan terjadi

CARA MEMBANTU ANAK:
1. Validasi perasaan mereka
2. Jangan terlalu lama mengucapkan selamat tinggal
3. Buat ritual perpisahan yang singkat
4. Yakinkan anak bahwa Anda akan menjemput
5. Fokus pada hal-hal positif

MEMBANGUN KEPERCAYAAN DIRI ANAK:
- Latih keterampilan sosial di rumah
- Ajak anak bermain dengan calon teman sekelas
- Berikan pujian atas keberanian mereka
- Ceritakan pengalaman positif Anda di sekolah
- Dorong anak untuk berbagi pengalaman

KAPAN PERLU BANTUAN PROFESIONAL:
- Kecemasan berlangsung lebih dari beberapa minggu
- Anak menolak makan atau tidur
- Perilaku berubah drastis
- Anak berbicara tentang menyakiti diri sendiri''',
        author: 'Psikolog Pendidikan - Dr. Rudi Hartono',
        ageCategories: ['3-5 Tahun', '6-10 Tahun'],
        category: 'Emosi',
        publishedDate: DateTime.now().subtract(Duration(days: 10)),
        imageUrl: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=600&h=400&fit=crop',
        readingTime: 7,
      ),
      Article(
        id: '12',
        title: 'Membangun Kebiasaan Tidur Sehat untuk Anak',
        description:
            'Panduan lengkap untuk memastikan anak mendapatkan tidur berkualitas setiap malam',
        content:
            '''Tidur yang cukup dan berkualitas sangat penting untuk pertumbuhan, perkembangan otak, dan kesehatan emosional anak.

KEBUTUHAN TIDUR BERDASARKAN USIA:
- Bayi (0-12 bulan): 14-17 jam
- Balita (1-2 tahun): 11-14 jam
- Prasekolah (3-5 tahun): 10-13 jam
- Usia sekolah (6-10 tahun): 9-11 jam

MANFAAT TIDUR YANG CUKUP:
1. Mendukung pertumbuhan fisik
2. Meningkatkan daya ingat dan konsentrasi
3. Mengatur emosi dengan lebih baik
4. Meningkatkan sistem kekebalan tubuh
5. Mendukung perkembangan otak

MENCIPTAKAN RUTINITAS TIDUR:
1. Tentukan waktu tidur yang konsisten
2. Mulai rutinitas 30-60 menit sebelum tidur
3. Aktivitas menenangkan (mandi, membaca cerita)
4. Hindari layar 1-2 jam sebelum tidur
5. Ciptakan lingkungan tidur yang nyaman

TIPS LINGKUNGAN TIDUR:
- Kamar yang gelap dan sejuk
- Suara yang tenang atau white noise
- Tempat tidur yang nyaman
- Tanpa gadget di kamar tidur
- Bau menenangkan (lavender)

MENGATASI MASALAH TIDUR:
- Anak susah tidur: Tambah aktivitas fisik siang hari
- Bangun di malam hari: Tetap tenang, bawa kembali ke tempat tidur
- Mimpi buruk: Tenangkan dan temani sampai tertidur
- Takut gelap: Gunakan lampu tidur redup''',
        author: 'dr. Andi Pratama, Sp.A',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Kesehatan',
        publishedDate: DateTime.now().subtract(Duration(days: 11)),
        imageUrl: 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&h=400&fit=crop',
        readingTime: 8,
      ),
    ];
  }

  static List<Video> getVideos() {
    return [
      Video(
        id: 'v1',
        title: 'Teori Perkembangan Kognitif pada Anak',
        description:
            'Penjelasan ringkas tentang tahapan dan teori perkembangan kognitif anak menurut para ahli.',
        videoUrl: 'https://www.youtube.com/watch?v=WeMJSC6HQ8Y',
        thumbnailUrl: 'https://img.youtube.com/vi/WeMJSC6HQ8Y/hqdefault.jpg',
        instructor: 'dr. Salmawati, SpA',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Parenting Positif',
        uploadedDate: DateTime.now().subtract(Duration(days: 7)),
        duration: 420,
        rating: 4.8,
      ),
      Video(
        id: 'v2',
        title: 'Cara Pijat Bayi yang Benar',
        description:
            'Panduan lengkap cara memijat bayi untuk kesehatan dan kenyamanan',
        videoUrl: 'https://www.youtube.com/watch?v=6JP-66D-gBY',
        thumbnailUrl: 'https://img.youtube.com/vi/6JP-66D-gBY/hqdefault.jpg',
        instructor: 'Bidan Ika, Instruktur Pijat Bayi',
        ageCategories: ['0-2 Tahun'],
        category: 'Mindful',
        uploadedDate: DateTime.now().subtract(Duration(days: 5)),
        duration: 600,
        rating: 4.6,
      ),
      Video(
        id: 'v3',
        title: 'Tips Toilet Training Anak Balita',
        description:
            'Cara mudah mengajarkan toilet training untuk anak balita',
        videoUrl: 'https://www.youtube.com/watch?v=3yEJRZR8YTw',
        thumbnailUrl: 'https://img.youtube.com/vi/3yEJRZR8YTw/hqdefault.jpg',
        instructor: 'dr. Tan Shot Yen',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Perkembangan',
        uploadedDate: DateTime.now().subtract(Duration(days: 3)),
        duration: 840,
        rating: 4.9,
      ),
      Video(
        id: 'v4',
        title: 'Mengatasi Anak Susah Makan',
        description:
            'Cara mudah mengatasi anak yang susah makan atau GTM',
        videoUrl: 'https://www.youtube.com/watch?v=T8J3EXCmpXY',
        thumbnailUrl: 'https://img.youtube.com/vi/T8J3EXCmpXY/hqdefault.jpg',
        instructor: 'dr. Reisa Broto Asmoro',
        ageCategories: ['0-2 Tahun', '3-5 Tahun'],
        category: 'Kesehatan',
        uploadedDate: DateTime.now().subtract(Duration(days: 2)),
        duration: 720,
        rating: 4.7,
      ),
      Video(
        id: 'v5',
        title: 'Tumbuh Kembang Anak 0-5 Tahun',
        description:
            'Mengenal tahapan perkembangan anak dari bayi hingga balita',
        videoUrl: 'https://www.youtube.com/watch?v=e8_frEfVBCw',
        thumbnailUrl: 'https://img.youtube.com/vi/e8_frEfVBCw/hqdefault.jpg',
        instructor: 'dr. Arifianto, SpA',
        ageCategories: ['0-2 Tahun', '3-5 Tahun'],
        category: 'Perkembangan',
        uploadedDate: DateTime.now().subtract(Duration(days: 4)),
        duration: 540,
        rating: 4.8,
      ),
      Video(
        id: 'v6',
        title: 'Mengatasi Demam pada Anak',
        description:
            'Cara tepat mengatasi demam pada bayi dan anak di rumah',
        videoUrl: 'https://www.youtube.com/watch?v=HglD41N_0Nw',
        thumbnailUrl: 'https://img.youtube.com/vi/HglD41N_0Nw/hqdefault.jpg',
        instructor: 'dr. Zaidul Akbar',
        ageCategories: ['0-2 Tahun', '3-5 Tahun'],
        category: 'Kesehatan',
        uploadedDate: DateTime.now().subtract(Duration(days: 6)),
        duration: 900,
        rating: 4.9,
      ),
      Video(
        id: 'v7',
        title: 'Jadwal Imunisasi Anak Lengkap',
        description:
            'Jadwal dan jenis imunisasi yang wajib untuk anak',
        videoUrl: 'https://www.youtube.com/watch?v=UvaW7IxtNeo',
        thumbnailUrl: 'https://img.youtube.com/vi/UvaW7IxtNeo/hqdefault.jpg',
        instructor: 'IDAI (Ikatan Dokter Anak Indonesia)',
        ageCategories: ['0-2 Tahun', '3-5 Tahun', '6-10 Tahun'],
        category: 'Kesehatan',
        uploadedDate: DateTime.now().subtract(Duration(days: 8)),
        duration: 660,
        rating: 4.7,
      ),
      Video(
        id: 'v8',
        title: 'Stimulasi Kecerdasan Anak',
        description:
            'Cara menstimulasi kecerdasan dan perkembangan otak anak',
        videoUrl: 'https://www.youtube.com/watch?v=LDO8OyAoImQ',
        thumbnailUrl: 'https://img.youtube.com/vi/LDO8OyAoImQ/hqdefault.jpg',
        instructor: 'Kak Seto Mulyadi',
        ageCategories: ['0-2 Tahun', '3-5 Tahun'],
        category: 'Stimulasi',
        uploadedDate: DateTime.now().subtract(Duration(days: 9)),
        duration: 780,
        rating: 4.8,
      ),
    ];
  }

  static List<Professional> getProfessionals() {
    return [
      Professional(
        id: 'p1',
        name: 'dr. Siti Nurhaliza, Sp.A',
        specialty: 'Dokter Anak',
        bio: 'Dokter anak berpengalaman lebih dari 15 tahun di bidang pediatri',
        profileImageUrl: 'https://via.placeholder.com/100x100?text=Dr.+Siti',
        expertise: ['Kesehatan Anak', 'Vaksinasi', 'Tumbuh Kembang'],
        rating: 4.9,
        yearsOfExperience: 15,
        availableSlots: [
          '2024-01-25T10:00:00Z',
          '2024-01-25T14:00:00Z',
          '2024-01-26T09:00:00Z',
        ],
      ),
      Professional(
        id: 'p2',
        name: 'Psikolog Ibu Dr. Rina Wijaya',
        specialty: 'Psikolog Anak',
        bio:
            'Spesialis psikologi perkembangan anak dengan gelar Master dari universitas terkemuka',
        profileImageUrl: 'https://via.placeholder.com/100x100?text=Dr.+Rina',
        expertise: ['Perkembangan Emosi', 'Perilaku Anak', 'Parenting'],
        rating: 4.8,
        yearsOfExperience: 12,
        availableSlots: [
          '2024-01-25T11:00:00Z',
          '2024-01-25T15:00:00Z',
          '2024-01-26T10:00:00Z',
        ],
      ),
      Professional(
        id: 'p3',
        name: 'Prof. Bambang Sutrisno',
        specialty: 'Psikolog Klinis',
        bio:
            'Profesor psikologi dengan pengalaman puluhan tahun menangani kasus keluarga',
        profileImageUrl:
            'https://via.placeholder.com/100x100?text=Prof.+Bambang',
        expertise: [
          'Psikologi Keluarga',
          'Manajemen Emosi',
          'Parenting Positif',
        ],
        rating: 4.9,
        yearsOfExperience: 20,
        availableSlots: ['2024-01-26T11:00:00Z', '2024-01-26T14:00:00Z'],
      ),
    ];
  }

  static List<Child> getSampleChildren() {
    return [
      Child(
        id: '1',
        name: 'Almara Putri',
        ageCategory: 0, // 0-2
        birthDate: DateTime.now().subtract(Duration(days: 365)),
        gender: 'Perempuan',
      ),
      Child(
        id: '2',
        name: 'Fajar Ramadhan',
        ageCategory: 1, // 3-5
        birthDate: DateTime.now().subtract(Duration(days: 730 + 365)),
        gender: 'Laki-laki',
      ),
    ];
  }

  static List<DevelopmentNote> getSampleNotes() {
    return [
      DevelopmentNote(
        id: '1',
        childId: '1',
        date: DateTime.now().subtract(Duration(days: 2)),
        title: 'Mulai Bisa Duduk Sendiri',
        category: 'Fisik',
        description: 'Almara sudah bisa duduk dengan stabil tanpa bantuan',
        tags: ['milestone', 'motor-kasar'],
        height: 65,
        weight: 7200,
        notes: 'Perkembangan yang sesuai dengan usia',
      ),
      DevelopmentNote(
        id: '2',
        childId: '2',
        date: DateTime.now().subtract(Duration(days: 1)),
        title: 'Percakapan Mulai Berkembang',
        category: 'Bahasa',
        description: 'Fajar semakin banyak berbicara dan membentuk kata-kata',
        tags: ['bahasa', 'komunikasi'],
        height: 105,
        weight: 16500,
        notes: 'Kosakata terus bertambah',
      ),
    ];
  }
}
