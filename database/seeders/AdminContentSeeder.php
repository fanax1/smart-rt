<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Warga;
use App\Models\RtSetting;
use App\Models\Pengumuman;
use App\Models\PengumumanFile;
use App\Models\Kegiatan;
use App\Models\KegiatanAnggaranItem;
use App\Models\KegiatanPengeluaran;
use App\Models\KegiatanPartisipasi;
use App\Models\IuranKomponen;
use App\Models\IuranPembayaran;
use App\Models\FinanceTransaction;
use App\Models\KartuKeluarga;
use App\Models\Dokumen;
use App\Models\DokumenFile;
use App\Models\CommitteePeriod;
use App\Models\CommitteeMember;
use App\Models\EmergencyContact;
use App\Models\JenisSurat;
use App\Models\PengajuanSurat;
use App\Models\PengajuanSuratFile;
use App\Models\PengajuanSuratApproval;
use App\Models\Ticket;
use App\Models\TicketMessage;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Storage;
use Carbon\Carbon;

class AdminContentSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Get Admin User
        $adminUser = User::where('role', 'admin')->first();
        $adminId = $adminUser ? $adminUser->id : 1;

        // 2. Seed RtSetting
        $settings = [
            'rt_name' => 'RT 004',
            'rt_number' => '004',
            'rw_number' => '005',
            'kelurahan' => 'BAHAGIA',
            'kecamatan' => 'BABELAN',
            'kota' => 'BEKASI',
            'provinsi' => 'JAWA BARAT',
            'alamat_kantor' => 'Kantor Sekretariat RT 004, KP UJUNG HARAPAN RW 005, KEL.BAHAGIA, KEC. BABELAN, BEKASI',
            'telepon_rt' => '08128149448',
            'email_rt' => 'rt004bahagia@gmail.com',
            'site_name' => 'SMART-RT 004',
            'tagline' => 'Kerukunan & Kebersamaan Warga',
            'deskripsi' => 'Portal resmi warga RT 004 / RW 005 Kelurahan Bahagia, Kecamatan Babelan, Bekasi. Mempermudah administrasi, pengaduan, dan iuran warga.',
            'warna_aksen' => '#10B981',
            'footer_text' => 'RT 004 / RW 005 Kelurahan Bahagia, Babelan, Bekasi',
            'copyright' => '© 2026 SMART-RT 004',
            'wa_link' => 'https://chat.whatsapp.com/rt004bahagia',
            'instagram' => 'https://instagram.com/rt004.bahagia',
            'facebook' => 'https://facebook.com/rt004.bahagia',
            'youtube' => 'https://youtube.com/rt004.bahagia',
            'email_publik' => 'rt004bahagia@gmail.com',
        ];

        foreach ($settings as $key => $value) {
            RtSetting::updateOrCreate(['key' => $key], ['value' => $value]);
        }

        // 3. Seed Pengumuman & PengumumanFile
        PengumumanFile::query()->delete();
        Pengumuman::query()->delete();
        $announcements = [
            [
                'judul' => 'Kerja Bakti Massal Kebersihan Lingkungan RT 004',
                'isi' => 'Diberitahukan kepada seluruh warga RT 004/RW 005 Kelurahan Bahagia bahwa akan diadakan kegiatan Kerja Bakti Massal pada hari Minggu, 28 Juni 2026 pukul 07.30 WIB. Titik kumpul di depan Pos Satpam Utama. Agenda utama meliputi pembersihan got/saluran air, perapihan tanaman liar, dan pembersihan pojok lapangan voli dari tumpukan sampah. Mohon partisipasi dan kehadiran seluruh kepala keluarga demi kenyamanan lingkungan bersama.',
                'kategori' => 'Jadwal',
                'target_audiens' => 'semua',
                'status' => 'published',
                'published_at' => Carbon::now()->subDays(1),
                'created_by' => $adminId,
            ],
            [
                'judul' => 'Pengingat Pembayaran Iuran Warga Bulanan - Periode Juni 2026',
                'isi' => 'Bapak/Ibu warga RT 004, kami mengingatkan kembali untuk pembayaran iuran bulanan (Kebersihan, Keamanan, dan Kas RT) periode Juni 2026. Pembayaran dapat dilakukan secara tunai ke bendahara RT or transfer ke rekening RT. Bagi warga yang melakukan transfer, mohon untuk mengunggah bukti transfer di halaman Iuran portal SMART-RT agar dapat diverifikasi oleh admin. Terima kasih atas kontribusi aktif Anda dalam membangun lingkungan yang bersih dan aman.',
                'kategori' => 'Lainnya',
                'target_audiens' => 'semua',
                'status' => 'published',
                'published_at' => Carbon::now()->subDays(5),
                'created_by' => $adminId,
            ],
            [
                'judul' => 'Laporan Keuangan Kas RT004 Periode Mei 2026',
                'isi' => 'Pengurus RT 004 menyampaikan laporan pertanggungjawaban keuangan kas RT periode bulan Mei 2026. Total Penerimaan Kas: Rp 1.850.000, Total Pengeluaran Kas (PJU, Sampah, Alat Tulis): Rp 1.200.000, Saldo Kas Akhir Mei: Rp 650.000. Detail laporan dalam bentuk PDF dapat diunduh pada menu Dokumentasi di portal SMART-RT. Transparansi keuangan adalah komitmen kami untuk kenyamanan dan kepercayaan warga.',
                'kategori' => 'Laporan Keuangan',
                'target_audiens' => 'semua',
                'status' => 'published',
                'published_at' => Carbon::now()->subDays(10),
                'created_by' => $adminId,
            ],
            [
                'judul' => 'Himbauan Keamanan Lingkungan dan Ketertiban Parkir',
                'isi' => "Menyikapi perkembangan situasi keamanan di wilayah sekitar, pengurus RT 004 menghimbau kepada seluruh warga untuk:\n1. Selalu mengunci ganda kendaraan bermotor Anda saat diparkir.\n2. Tidak memarkir mobil di bahu jalan gang utama yang dapat mengganggu akses mobil pemadam kebakaran atau ambulans.\n3. Segera laporkan kepada petugas keamanan RT jika melihat ada orang yang mencurigakan di area RT 004.\n\nMari kita jaga bersama keamanan lingkungan kita.",
                'kategori' => 'Peraturan RT',
                'target_audiens' => 'semua',
                'status' => 'published',
                'published_at' => Carbon::now()->subDays(12),
                'created_by' => $adminId,
            ],
        ];

        foreach ($announcements as $ann) {
            $p = Pengumuman::create($ann);
            if ($p->judul === 'Laporan Keuangan Kas RT004 Periode Mei 2026') {
                $filePath = 'pengumuman/lampiran_keuangan_mei_2026.pdf';
                Storage::disk('public')->put($filePath, 'Lampiran PDF Laporan Keuangan');
                $p->files()->create([
                    'original_name' => 'Lampiran_Laporan_Keuangan_Mei_2026.pdf',
                    'path' => $filePath,
                    'size' => 125000,
                    'mime_type' => 'application/pdf',
                ]);
            }
        }

        // 4. Seed Kegiatan, Anggaran, Pengeluaran & Partisipasi
        KegiatanPartisipasi::query()->delete();
        KegiatanPengeluaran::query()->delete();
        KegiatanAnggaranItem::query()->delete();
        Kegiatan::query()->delete();

        $activities = [
            [
                'judul' => 'Kerja Bakti Kebersihan Lingkungan RT 004',
                'tanggal' => Carbon::now()->addDays(2)->toDateString(),
                'jam_mulai' => '07:30:00',
                'jam_selesai' => '11:30:00',
                'lokasi' => 'Lingkungan RT 004, Kp Ujung Harapan',
                'kategori' => 'Kerja Bakti',
                'memerlukan_dana' => true,
                'estimasi_biaya' => 150000.00,
                'status_kegiatan' => 'Disetujui',
                'deskripsi' => 'Membersihkan saluran got/drainase utama, perapihan dahan pohon liar, dan membersihkan tumpukan sampah di sekitar lapangan voli.',
                'penanggung_jawab' => 'Budi Rohman',
                'target_peserta' => 50,
                'wajib_hadir' => true,
                'sumber_dana' => 'Kas RT',
                'penanggung_jawab_dana' => 'Bendahara RT',
                'catatan_anggaran' => 'Konsumsi (snack + minum) Rp 100.000, Kantong sampah besar & sapu lidi Rp 50.000.',
            ],
            [
                'judul' => 'Rapat Bulanan Pengurus RT 004',
                'tanggal' => Carbon::now()->addDays(8)->toDateString(),
                'jam_mulai' => '19:30:00',
                'jam_selesai' => '22:00:00',
                'lokasi' => 'Balai Warga RT 004',
                'kategori' => 'Rapat Warga',
                'memerlukan_dana' => false,
                'estimasi_biaya' => 0.00,
                'status_kegiatan' => 'Disetujui',
                'deskripsi' => 'Evaluasi kinerja bulanan petugas keamanan dan kebersihan, koordinasi persiapan perlombaan HUT RI ke-81.',
                'penanggung_jawab' => 'Fatkhur Rohman',
                'target_peserta' => 15,
                'wajib_hadir' => false,
            ],
            [
                'judul' => 'Pesta Rakyat Hari Kemerdekaan RI ke-81',
                'tanggal' => Carbon::now()->addDays(52)->toDateString(),
                'jam_mulai' => '08:00:00',
                'jam_selesai' => '17:00:00',
                'lokasi' => 'Lapangan Voli RT 004',
                'kategori' => 'Perayaan',
                'memerlukan_dana' => true,
                'estimasi_biaya' => 1200000.00,
                'status_kegiatan' => 'Draft',
                'deskripsi' => 'Berbagai perlombaan anak-anak (balap karung, makan kerupuk, kelereng) dan perlombaan dewasa (voli, catur), ditutup dengan pembagian hadiah.',
                'penanggung_jawab' => 'Hendra Wijaya',
                'target_peserta' => 100,
                'wajib_hadir' => false,
                'sumber_dana' => 'Iuran Warga & Sponsor',
                'penanggung_jawab_dana' => 'Panitia Agustusan',
                'catatan_anggaran' => 'Hadiah lomba Rp 800.000, Sewa tenda & sound system Rp 400.000.',
            ],
        ];

        $createdActivities = [];
        foreach ($activities as $act) {
            $createdActivities[] = Kegiatan::create($act);
        }

        // Anggaran items & pengeluaran untuk kegiatan 1 (Kerja Bakti)
        if (isset($createdActivities[0])) {
            $act1 = $createdActivities[0];
            KegiatanAnggaranItem::create([
                'kegiatan_id' => $act1->id,
                'nama_kebutuhan' => 'Konsumsi & Snack Warga',
                'qty' => 1,
                'harga_satuan' => 100000.00,
                'subtotal' => 100000.00,
                'keterangan' => 'Gorengan, kopi, dan air mineral galon',
            ]);
            KegiatanAnggaranItem::create([
                'kegiatan_id' => $act1->id,
                'nama_kebutuhan' => 'Kantong Plastik Sampah Besar & Sapu Lidi',
                'qty' => 5,
                'harga_satuan' => 10000.00,
                'subtotal' => 50000.00,
                'keterangan' => 'Perlengkapan kebersihan got',
            ]);

            KegiatanPengeluaran::create([
                'kegiatan_id' => $act1->id,
                'tanggal_pengeluaran' => Carbon::now()->toDateString(),
                'nama_pengeluaran' => 'Pembelian Kantong Sampah & Sapu Lidi',
                'kategori_pengeluaran' => 'Peralatan',
                'nominal' => 50000.00,
                'metode_pembayaran' => 'Tunai',
                'keterangan' => 'Dibeli di toko kelontong RT 004',
            ]);

            // Partisipasi kehadiran warga
            $sampleWargas = Warga::take(5)->get();
            foreach ($sampleWargas as $w) {
                KegiatanPartisipasi::create([
                    'kegiatan_id' => $act1->id,
                    'warga_id' => $w->id,
                    'user_id' => $w->user?->id,
                    'status' => 'ikut',
                    'catatan' => 'Siap hadir membawa cangkul & sapu lidi',
                ]);
            }
        }

        // 5. Seed IuranKomponen
        IuranKomponen::query()->delete();
        $components = [
            [
                'nama' => 'Iuran Kebersihan',
                'nominal' => 20000.00,
                'keterangan' => 'Pengangkutan sampah rumah tangga mingguan',
                'urutan' => 1,
                'is_active' => true,
            ],
            [
                'nama' => 'Iuran Keamanan',
                'nominal' => 25000.00,
                'keterangan' => 'Honor petugas keamanan & pemeliharaan pos ronda',
                'urutan' => 2,
                'is_active' => true,
            ],
            [
                'nama' => 'Iuran Kas RT',
                'nominal' => 10000.00,
                'keterangan' => 'Dana sosial kemasyarakatan & kas RT',
                'urutan' => 3,
                'is_active' => true,
            ],
        ];

        foreach ($components as $comp) {
            IuranKomponen::create($comp);
        }

        // 6. Seed IuranPembayaran & FinanceTransaction
        IuranPembayaran::query()->delete();
        FinanceTransaction::query()->delete();

        $families = KartuKeluarga::all();
        $monthsToSeed = [
            Carbon::now()->subMonth()->startOfMonth(), // Mei
            Carbon::now()->startOfMonth(),             // Juni
        ];

        foreach ($families as $kk) {
            foreach ($monthsToSeed as $period) {
                $dateOffset = rand(1, 10);
                $payDate = (clone $period)->addDays($dateOffset);
                $methods = ['Tunai', 'Transfer Bank', 'E-Wallet'];
                $method = $methods[$kk->id % count($methods)];
                
                $payment = IuranPembayaran::create([
                    'kartu_keluarga_id' => $kk->id,
                    'periode' => $period->toDateString(),
                    'jumlah_dibayar' => 55000.00,
                    'tanggal_bayar' => $payDate->toDateString(),
                    'metode_pembayaran' => $method,
                    'status_verifikasi' => 'verified',
                    'bukti_pembayaran' => $method === 'Transfer Bank' ? 'iuran/bukti-pembayaran/dummy_receipt.jpg' : null,
                    'catatan' => 'Lunas iuran bulanan',
                    'created_by' => $adminId,
                    'verified_by' => $adminId,
                    'verified_at' => $payDate->copy()->addHours(2),
                ]);

                FinanceTransaction::create([
                    'tipe' => 'pemasukan',
                    'kategori' => 'Iuran',
                    'jumlah' => 55000.00,
                    'deskripsi' => 'Pembayaran Iuran Warga - Rumah No. ' . ($kk->hunian?->no_rumah ?? '-') . ' (' . $kk->nama_kepala_keluarga . ')',
                    'tanggal' => $payment->tanggal_bayar,
                    'status' => 'Berhasil',
                    'created_by' => $adminId,
                ]);
            }
        }

        $expenses = [
            [
                'tipe' => 'pengeluaran',
                'kategori' => 'Keamanan',
                'jumlah' => 350000.00,
                'deskripsi' => 'Honor Petugas Keamanan Periode Mei 2026',
                'tanggal' => Carbon::now()->subMonth()->startOfMonth()->addDays(28)->toDateString(),
            ],
            [
                'tipe' => 'pengeluaran',
                'kategori' => 'Kebersihan',
                'jumlah' => 300000.00,
                'deskripsi' => 'Biaya Pembuangan Sampah TPA Periode Mei 2026',
                'tanggal' => Carbon::now()->subMonth()->startOfMonth()->addDays(28)->toDateString(),
            ],
            [
                'tipe' => 'pengeluaran',
                'kategori' => 'Keamanan',
                'jumlah' => 350000.00,
                'deskripsi' => 'Honor Petugas Keamanan Periode Juni 2026',
                'tanggal' => Carbon::now()->startOfMonth()->addDays(25)->toDateString(),
            ],
            [
                'tipe' => 'pengeluaran',
                'kategori' => 'Fasilitas',
                'jumlah' => 120000.00,
                'deskripsi' => 'Pembelian Bohlam Lampu PJU Blok B yang Mati',
                'tanggal' => Carbon::now()->subDays(7)->toDateString(),
            ],
        ];

        foreach ($expenses as $exp) {
            FinanceTransaction::create(array_merge($exp, [
                'status' => 'Berhasil',
                'created_by' => $adminId,
            ]));
        }

        // 7. Seed Dokumen & DokumenFile
        DokumenFile::query()->delete();
        Dokumen::query()->delete();

        $documents = [
            [
                'judul' => 'Surat Keputusan Susunan Pengurus RT 004 Periode 2024-2027',
                'slug' => 'sk-susunan-pengurus-rt-004-periode-2024-2027',
                'deskripsi' => 'Dokumen resmi penetapan susunan pengurus Rukun Tetangga (RT) 004 RW 005 Kelurahan Bahagia.',
                'kategori' => 'Struktur Pengurus',
                'tipe' => 'manual_upload',
                'visibility' => 'publik',
                'status' => 'published',
                'periode_bulan' => 6,
                'periode_tahun' => 2026,
                'published_at' => Carbon::now()->subDays(20),
                'created_by' => $adminId,
                'file_name' => 'sk_pengurus_rt_004.pdf',
                'file_path' => 'dokumen-rt/sk_pengurus_rt_004.pdf',
            ],
            [
                'judul' => 'Laporan Pertanggungjawaban Keuangan RT 004 Bulan Mei 2026',
                'slug' => 'laporan-pertanggungjawaban-keuangan-rt-004-bulan-mei-2026',
                'deskripsi' => 'Laporan kas RT terperinci mencakup pemasukan dari iuran warga dan pengeluaran operasional RT sepanjang Mei 2026.',
                'kategori' => 'Laporan Keuangan',
                'tipe' => 'manual_upload',
                'visibility' => 'publik',
                'status' => 'published',
                'periode_bulan' => 5,
                'periode_tahun' => 2026,
                'published_at' => Carbon::now()->subDays(10),
                'created_by' => $adminId,
                'file_name' => 'laporan_keuangan_mei_2026.pdf',
                'file_path' => 'dokumen-rt/laporan_keuangan_mei_2026.pdf',
            ],
            [
                'judul' => 'Formulir Pelaporan Warga Baru RT 004',
                'slug' => 'formulir-pelaporan-warga-baru-rt-004',
                'deskripsi' => 'Formulir kosong yang wajib diisi oleh warga baru yang pindah masuk ke lingkungan RT 004.',
                'kategori' => 'Formulir',
                'tipe' => 'form_template',
                'visibility' => 'publik',
                'status' => 'published',
                'periode_bulan' => null,
                'periode_tahun' => null,
                'published_at' => Carbon::now()->subDays(15),
                'created_by' => $adminId,
                'file_name' => 'formulir_warga_baru.pdf',
                'file_path' => 'dokumen-rt/formulir_warga_baru.pdf',
            ]
        ];

        foreach ($documents as $doc) {
            $fileName = $doc['file_name'];
            $filePath = $doc['file_path'];
            
            unset($doc['file_name']);
            unset($doc['file_path']);

            $createdDoc = Dokumen::create($doc);
            Storage::disk('public')->put($filePath, 'Ini adalah file simulasi ' . $createdDoc->judul . '.');

            $createdDoc->files()->create([
                'original_name' => $fileName,
                'path' => $filePath,
                'mime_type' => 'application/pdf',
                'size' => 102400,
                'file_type' => 'main_file',
            ]);
        }

        // 8. Seed CommitteePeriod & CommitteeMember (Struktur Pengurus RT)
        CommitteeMember::query()->delete();
        CommitteePeriod::query()->delete();

        $period = CommitteePeriod::create([
            'name' => 'Periode 2024 - 2027',
            'start_year' => 2024,
            'end_year' => 2027,
            'status' => 'active',
            'is_active' => true,
            'description' => 'Susunan Pengurus Rukun Tetangga (RT) 004 / RW 005 Kelurahan Bahagia Masa Bakti 2024-2027.',
        ]);

        $members = [
            [
                'name' => 'Budi Santoso',
                'position' => 'Ketua RT 004',
                'category' => 'core',
                'phone' => '08128149448',
                'email' => 'ketua.rt004@smart-rt.test',
                'description' => 'Bertanggung jawab memimpin dan mengoordinasikan seluruh kegiatan RT 004.',
                'sort_order' => 1,
                'is_active' => true,
            ],
            [
                'name' => 'Siti Rahmawati',
                'position' => 'Sekretaris RT',
                'category' => 'core',
                'phone' => '081298765432',
                'email' => 'sekretaris.rt004@smart-rt.test',
                'description' => 'Mengelola persuratan, administrasi kependudukan, dan data warga.',
                'sort_order' => 2,
                'is_active' => true,
            ],
            [
                'name' => 'Dewi Lestari',
                'position' => 'Bendahara RT',
                'category' => 'core',
                'phone' => '081298765433',
                'email' => 'bendahara.rt004@smart-rt.test',
                'description' => 'Mengelola keuangan kas RT, penagihan iuran warga, dan pembukuan kas.',
                'sort_order' => 3,
                'is_active' => true,
            ],
            [
                'name' => 'Agus Setiawan',
                'position' => 'Seksi Keamanan & Ketertiban',
                'category' => 'division',
                'phone' => '081298765434',
                'email' => 'keamanan.rt004@smart-rt.test',
                'description' => 'Mengkoordinir petugas satpam, jadwal ronda malam, dan keamanan lingkungan.',
                'sort_order' => 4,
                'is_active' => true,
            ],
            [
                'name' => 'Fajar Nugroho',
                'position' => 'Seksi Kebersihan & Lingkungan Hidup',
                'category' => 'division',
                'phone' => '081298765435',
                'email' => 'kebersihan.rt004@smart-rt.test',
                'description' => 'Mengawasi jadwal pembuangan sampah warga dan menginisiasi kerja bakti.',
                'sort_order' => 5,
                'is_active' => true,
            ],
            [
                'name' => 'Hendra Wijaya',
                'position' => 'Seksi Pembangunan & Fasilitas',
                'category' => 'division',
                'phone' => '081298765436',
                'email' => 'sarana.rt004@smart-rt.test',
                'description' => 'Pemeliharaan lampu penerangan jalan (PJU), saluran got, dan balai warga.',
                'sort_order' => 6,
                'is_active' => true,
            ],
            [
                'name' => 'Rian Pratama',
                'position' => 'Seksi Kepemudaan & Olahraga',
                'category' => 'member',
                'phone' => '081298765437',
                'email' => 'pemuda.rt004@smart-rt.test',
                'description' => 'Mengoordinir kegiatan karang taruna, turnamen voli, dan perayaan 17 Agustus.',
                'sort_order' => 7,
                'is_active' => true,
            ],
        ];

        foreach ($members as $mem) {
            $period->members()->create($mem);
        }

        // 9. Seed EmergencyContact (Kontak Darurat)
        EmergencyContact::query()->delete();
        $emergencyContacts = [
            [
                'name' => 'Pos Keamanan / Satpam RT 004',
                'phone' => '08128149448',
                'role' => 'Keamanan Lingkungan',
                'description' => 'Standby 24 Jam di Pos Satpam Utama RT 004 RW 005',
                'sort_order' => 1,
                'is_active' => true,
            ],
            [
                'name' => 'Puskesmas Kelurahan Bahagia',
                'phone' => '02189123456',
                'role' => 'Layanan Kesehatan',
                'description' => 'Puskesmas Pembantu Kelurahan Bahagia Babelan',
                'sort_order' => 2,
                'is_active' => true,
            ],
            [
                'name' => 'Polsek Babelan',
                'phone' => '02189110110',
                'role' => 'Kepolisian Resor',
                'description' => 'Kantor Polsek Babelan, Bekasi Kabupaten',
                'sort_order' => 3,
                'is_active' => true,
            ],
            [
                'name' => 'Pemadam Kebakaran Sektor Babelan',
                'phone' => '02189123113',
                'role' => 'Pemadam Kebakaran',
                'description' => 'Pos Damkar Wilayah Babelan & Tarumajaya',
                'sort_order' => 4,
                'is_active' => true,
            ],
            [
                'name' => 'Gangguan Listrik PLN Bekasi',
                'phone' => '123',
                'role' => 'Layanan Darurat PLN',
                'description' => 'Call Center PLN 123 (Area Bekasi)',
                'sort_order' => 5,
                'is_active' => true,
            ],
        ];

        foreach ($emergencyContacts as $contact) {
            EmergencyContact::create($contact);
        }

        // 10. Seed PengajuanSurat, PengajuanSuratFile, PengajuanSuratApproval
        PengajuanSuratApproval::query()->delete();
        PengajuanSuratFile::query()->delete();
        PengajuanSurat::query()->delete();

        $firstFamily = KartuKeluarga::with('wargas')->first();
        $secondFamily = KartuKeluarga::with('wargas')->skip(1)->first();
        $jenisSkck = JenisSurat::where('kode', 'SKCK')->orWhere('nama', 'like', '%SKCK%')->first();
        $jenisDomisili = JenisSurat::where('kode', 'DOMISILI')->orWhere('nama', 'like', '%Domisili%')->first();
        $jenisNikah = JenisSurat::where('kode', 'PENGANTAR_NIKAH')->orWhere('nama', 'like', '%Nikah%')->first();

        if ($firstFamily && $firstFamily->wargas->isNotEmpty() && $jenisSkck) {
            $pemohon1 = $firstFamily->wargas->first();
            $surat1 = PengajuanSurat::create([
                'kartu_keluarga_id' => $firstFamily->id,
                'pemohon_warga_id' => $pemohon1->id,
                'jenis_surat_id' => $jenisSkck->id,
                'nomor_pengajuan' => 'SRT/004/2026/06/001',
                'nomor_surat' => '470/01/RT.004/VI/2026',
                'ringkasan_keperluan' => 'Permohonan Surat Pengantar SKCK untuk melamar pekerjaan BUMN',
                'data_pengajuan' => [
                    'keperluan' => 'Melamar Pekerjaan di PT Pertamina (Persero)',
                    'tujuan_instansi' => 'Polsek Babelan',
                ],
                'catatan_warga' => 'Mohon diproses segera ya Pak RT, berkas pendaftaran ditutup lusa.',
                'catatan_admin' => 'Sudah diverifikasi dan disetujui. Surat pengantar fisik sudah ditandatangani dan siap diambil.',
                'status' => 'selesai',
                'tanggal_pengajuan' => Carbon::now()->subDays(4),
                'tanggal_diverifikasi' => Carbon::now()->subDays(3),
                'tanggal_disetujui' => Carbon::now()->subDays(2),
                'tanggal_selesai' => Carbon::now()->subDay(),
                'processed_by' => $adminId,
            ]);

            $surat1->files()->create([
                'uploaded_by' => $pemohon1->user?->id ?? $adminId,
                'kategori' => 'dokumen_pendukung',
                'label' => 'KTP Pemohon',
                'original_name' => 'KTP_Ahmad_Subarjo.jpg',
                'path' => 'pengajuan-surat/ktp_pemohon_001.jpg',
                'mime_type' => 'image/jpeg',
                'size' => 204800,
                'is_admin_file' => false,
            ]);

            $surat1->approvals()->create([
                'approved_by' => $adminId,
                'status' => 'disetujui',
                'notes' => 'Berkas identitas lengkap dan iuran bulanan telah lunas.',
            ]);
        }

        if ($secondFamily && $secondFamily->wargas->isNotEmpty() && $jenisDomisili) {
            $pemohon2 = $secondFamily->wargas->first();
            $surat2 = PengajuanSurat::create([
                'kartu_keluarga_id' => $secondFamily->id,
                'pemohon_warga_id' => $pemohon2->id,
                'jenis_surat_id' => $jenisDomisili->id,
                'nomor_pengajuan' => 'SRT/004/2026/06/002',
                'nomor_surat' => null,
                'ringkasan_keperluan' => 'Surat Keterangan Domisili Tempat Tinggal Sementara',
                'data_pengajuan' => [
                    'keperluan' => 'Pembukaan Rekening Bank Tabungan',
                    'alamat_domisili' => 'Rumah No. 02, RT 004 RW 005',
                ],
                'catatan_warga' => 'Untuk syarat kelengkapan administrasi kantor cabang bank.',
                'catatan_admin' => 'Sedang dalam proses verifikasi kartu keluarga.',
                'status' => 'diajukan',
                'tanggal_pengajuan' => Carbon::now()->subDays(1),
                'processed_by' => null,
            ]);

            $surat2->files()->create([
                'uploaded_by' => $pemohon2->user?->id ?? $adminId,
                'kategori' => 'dokumen_pendukung',
                'label' => 'Kartu Keluarga',
                'original_name' => 'KK_Budi_Rohman.pdf',
                'path' => 'pengajuan-surat/kk_pemohon_002.pdf',
                'mime_type' => 'application/pdf',
                'size' => 312000,
                'is_admin_file' => false,
            ]);
        }

        // 11. Seed Ticket & TicketMessage (Live Ticketing / Layanan Bantuan Warga)
        TicketMessage::query()->delete();
        Ticket::query()->delete();

        $t1 = Ticket::create([
            'nomor_tiket' => 'TIK-202606-001',
            'user_id' => null,
            'nama_lengkap' => 'Ahmad Subarjo',
            'whatsapp' => '081298765431',
            'no_rumah' => '01',
            'email' => 'ahmad@smart-rt.test',
            'keperluan' => 'Kendala Pembayaran Iuran',
            'kategori' => 'Iuran Warga',
            'judul' => 'Bukti Transfer Iuran Belum Berubah Menjadi Terverifikasi',
            'pesan' => 'Selamat siang Admin RT, saya sudah transfer iuran bulanan kemarin malam melalui BCA, tapi statusnya masih Menunggu Verifikasi.',
            'status' => 'Selesai',
        ]);

        TicketMessage::create([
            'ticket_id' => $t1->id,
            'sender_id' => null,
            'is_admin' => false,
            'message' => 'Selamat siang Admin RT, saya sudah transfer iuran bulanan kemarin malam melalui BCA, tapi statusnya masih Menunggu Verifikasi.',
        ]);

        TicketMessage::create([
            'ticket_id' => $t1->id,
            'sender_id' => $adminId,
            'is_admin' => true,
            'message' => 'Halo Pak Ahmad, terima kasih infonya. Mutasi rekening sudah kami cek dan pembayaran Anda telah kami verifikasi lunas. Terima kasih atas partisipasinya!',
        ]);

        $t2 = Ticket::create([
            'nomor_tiket' => 'TIK-202606-002',
            'user_id' => null,
            'nama_lengkap' => 'Budi Rohman',
            'whatsapp' => '081298765432',
            'no_rumah' => '02',
            'email' => 'budi@smart-rt.test',
            'keperluan' => 'Pengajuan Surat',
            'kategori' => 'Administrasi',
            'judul' => 'Berapa Lama Proses Pembuatan Surat Pengantar SKCK?',
            'pesan' => 'Halo Admin, mau bertanya biasanya berapa lama estimasi surat pengantar SKCK selesai ditandatangani?',
            'status' => 'Diproses',
        ]);

        TicketMessage::create([
            'ticket_id' => $t2->id,
            'sender_id' => null,
            'is_admin' => false,
            'message' => 'Halo Admin, mau bertanya biasanya berapa lama estimasi surat pengantar SKCK selesai ditandatangani?',
        ]);

        TicketMessage::create([
            'ticket_id' => $t2->id,
            'sender_id' => $adminId,
            'is_admin' => true,
            'message' => 'Halo Pak Budi, estimasi proses 1x24 jam kerja di hari kerja. Jika berkas KTP dan KK sudah lengkap di aplikasi, surat akan segera kami terbitkan hari ini.',
        ]);
    }
}
