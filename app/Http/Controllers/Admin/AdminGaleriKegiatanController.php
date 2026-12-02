<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\GaleriKegiatan;
use App\Models\Kegiatan;
use Carbon\Carbon;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Inertia\Inertia;
use Inertia\Response;

class AdminGaleriKegiatanController extends Controller
{
    public function index(Request $request): Response
    {
        $search = (string) $request->query('search', '');
        $kategori = (string) $request->query('kategori', 'all');
        $status = (string) $request->query('status', 'all');

        $query = GaleriKegiatan::with('kegiatan')
            ->latest('tanggal')
            ->latest('id');

        if ($search !== '') {
            $query->where(function ($q) use ($search) {
                $q->where('judul', 'like', "%{$search}%")
                    ->orWhere('deskripsi', 'like', "%{$search}%")
                    ->orWhere('kategori', 'like', "%{$search}%");
            });
        }

        if ($kategori !== 'all') {
            $query->where('kategori', $kategori);
        }

        if ($status === 'active') {
            $query->where('is_active', true);
        } elseif ($status === 'inactive') {
            $query->where('is_active', false);
        }

        $galeris = $query->get()->map(function (GaleriKegiatan $item) {
            return [
                'id' => $item->id,
                'kegiatan_id' => $item->kegiatan_id,
                'kegiatan_judul' => $item->kegiatan?->judul,
                'judul' => $item->judul,
                'deskripsi' => $item->deskripsi,
                'foto' => $item->foto,
                'foto_url' => $item->foto_url,
                'kategori' => $item->kategori ?: 'Dokumentasi Kegiatan',
                'tanggal' => $item->tanggal ? $item->tanggal->format('Y-m-d') : null,
                'tanggal_formatted' => $item->tanggal ? Carbon::parse($item->tanggal)->translatedFormat('d F Y') : Carbon::parse($item->created_at)->translatedFormat('d F Y'),
                'is_active' => (bool) $item->is_active,
                'created_at' => $item->created_at->format('Y-m-d H:i'),
            ];
        });

        // Data kegiatan untuk pilihan dropdown
        $kegiatans = Kegiatan::select('id', 'judul', 'kategori', 'tanggal')
            ->orderByDesc('tanggal')
            ->get()
            ->map(fn ($k) => [
                'id' => $k->id,
                'judul' => $k->judul,
                'kategori' => $k->kategori,
                'tanggal' => $k->tanggal ? $k->tanggal->format('Y-m-d') : null,
            ]);

        $availableCategories = GaleriKegiatan::whereNotNull('kategori')
            ->distinct()
            ->pluck('kategori')
            ->filter()
            ->values();

        $stats = [
            'total' => GaleriKegiatan::count(),
            'active' => GaleriKegiatan::where('is_active', true)->count(),
            'inactive' => GaleriKegiatan::where('is_active', false)->count(),
            'with_event' => GaleriKegiatan::whereNotNull('kegiatan_id')->count(),
        ];

        return Inertia::render('Admin/GaleriKegiatan', [
            'galeris' => $galeris,
            'kegiatans' => $kegiatans,
            'availableCategories' => $availableCategories,
            'filters' => [
                'search' => $search,
                'kategori' => $kategori,
                'status' => $status,
            ],
            'stats' => $stats,
        ]);
    }

    public function store(Request $request): RedirectResponse
    {
        $hasMultiple = $request->hasFile('fotos');
        $hasSingle = $request->hasFile('foto');

        if (! $hasMultiple && ! $hasSingle) {
            return back()->withErrors([
                'fotos' => 'Foto dokumentasi kegiatan wajib diunggah (minimal satu foto).',
                'foto' => 'Foto dokumentasi kegiatan wajib diunggah.',
            ]);
        }

        $validated = $request->validate([
            'judul' => ['required', 'string', 'max:255'],
            'deskripsi' => ['nullable', 'string'],
            'foto' => ['nullable', 'file', 'image', 'mimes:jpg,jpeg,png,webp', 'max:5120'],
            'fotos' => ['nullable', 'array', 'max:20'],
            'fotos.*' => ['file', 'image', 'mimes:jpg,jpeg,png,webp', 'max:5120'],
            'kegiatan_id' => ['nullable', 'exists:kegiatans,id'],
            'kategori' => ['nullable', 'string', 'max:100'],
            'tanggal' => ['nullable', 'date'],
            'is_active' => ['nullable', 'boolean'],
        ], [
            'judul.required' => 'Judul kegiatan wajib diisi.',
            'foto.image' => 'File harus berupa gambar.',
            'foto.mimes' => 'Format gambar yang diperbolehkan: JPG, JPEG, PNG, WEBP.',
            'foto.max' => 'Ukuran gambar maksimal 5 MB.',
            'fotos.max' => 'Maksimal 20 foto per sekali unggah.',
            'fotos.*.image' => 'Setiap file harus berupa gambar.',
            'fotos.*.mimes' => 'Format gambar yang diperbolehkan: JPG, JPEG, PNG, WEBP.',
            'fotos.*.max' => 'Ukuran setiap gambar maksimal 5 MB.',
        ]);

        /** @var array<\Illuminate\Http\UploadedFile> $files */
        $files = [];
        if ($request->hasFile('fotos')) {
            $uploaded = $request->file('fotos');
            $files = is_array($uploaded) ? $uploaded : [$uploaded];
        } elseif ($request->hasFile('foto')) {
            $files = [$request->file('foto')];
        }

        $tanggal = !empty($validated['tanggal']) ? $validated['tanggal'] : Carbon::now()->toDateString();
        $isActive = $request->boolean('is_active', true);
        $userId = $request->user()?->id;
        $totalFiles = count($files);

        DB::transaction(function () use ($files, $validated, $tanggal, $isActive, $userId) {
            foreach ($files as $file) {
                $path = $file->store('galeri-kegiatan', 'public');

                GaleriKegiatan::create([
                    'kegiatan_id' => $validated['kegiatan_id'] ?? null,
                    'judul' => $validated['judul'],
                    'deskripsi' => $validated['deskripsi'] ?? null,
                    'foto' => $path,
                    'kategori' => $validated['kategori'] ?? 'Dokumentasi Kegiatan',
                    'tanggal' => $tanggal,
                    'is_active' => $isActive,
                    'created_by' => $userId,
                ]);
            }
        });

        $message = $totalFiles > 1
            ? "Berhasil menambahkan {$totalFiles} foto ke galeri kegiatan sekaligus."
            : 'Foto galeri kegiatan berhasil ditambahkan.';

        return redirect()
            ->route('admin.events.gallery.index')
            ->with('success', $message);
    }

    public function update(Request $request, GaleriKegiatan $galeriKegiatan): RedirectResponse
    {
        $validated = $request->validate([
            'judul' => ['required', 'string', 'max:255'],
            'deskripsi' => ['nullable', 'string'],
            'foto' => ['nullable', 'file', 'image', 'mimes:jpg,jpeg,png,webp', 'max:5120'],
            'fotos' => ['nullable', 'array', 'max:20'],
            'fotos.*' => ['file', 'image', 'mimes:jpg,jpeg,png,webp', 'max:5120'],
            'kegiatan_id' => ['nullable', 'exists:kegiatans,id'],
            'kategori' => ['nullable', 'string', 'max:100'],
            'tanggal' => ['nullable', 'date'],
            'is_active' => ['nullable', 'boolean'],
        ], [
            'judul.required' => 'Judul kegiatan wajib diisi.',
            'foto.image' => 'File harus berupa gambar.',
            'foto.mimes' => 'Format gambar yang diperbolehkan: JPG, JPEG, PNG, WEBP.',
            'foto.max' => 'Ukuran gambar maksimal 5 MB.',
            'fotos.max' => 'Maksimal 20 foto tambahan per sekali unggah.',
            'fotos.*.image' => 'Setiap file harus berupa gambar.',
            'fotos.*.mimes' => 'Format gambar yang diperbolehkan: JPG, JPEG, PNG, WEBP.',
            'fotos.*.max' => 'Ukuran setiap gambar maksimal 5 MB.',
        ]);

        $path = $galeriKegiatan->foto;

        if ($request->hasFile('foto')) {
            if ($path && Storage::disk('public')->exists($path)) {
                Storage::disk('public')->delete($path);
            }
            $path = $request->file('foto')->store('galeri-kegiatan', 'public');
        }

        $tanggal = !empty($validated['tanggal']) ? $validated['tanggal'] : $galeriKegiatan->tanggal;
        $isActive = $request->has('is_active') ? $request->boolean('is_active') : $galeriKegiatan->is_active;

        $galeriKegiatan->update([
            'kegiatan_id' => $validated['kegiatan_id'] ?? null,
            'judul' => $validated['judul'],
            'deskripsi' => $validated['deskripsi'] ?? null,
            'foto' => $path,
            'kategori' => $validated['kategori'] ?? 'Dokumentasi Kegiatan',
            'tanggal' => $tanggal,
            'is_active' => $isActive,
        ]);

        // Simpan foto tambahan jika diunggah
        $additionalCount = 0;
        if ($request->hasFile('fotos')) {
            $extraFiles = $request->file('fotos');
            $extraFiles = is_array($extraFiles) ? $extraFiles : [$extraFiles];
            $userId = $request->user()?->id;

            DB::transaction(function () use ($extraFiles, $validated, $tanggal, $isActive, $userId, &$additionalCount) {
                foreach ($extraFiles as $file) {
                    $extraPath = $file->store('galeri-kegiatan', 'public');

                    GaleriKegiatan::create([
                        'kegiatan_id' => $validated['kegiatan_id'] ?? null,
                        'judul' => $validated['judul'],
                        'deskripsi' => $validated['deskripsi'] ?? null,
                        'foto' => $extraPath,
                        'kategori' => $validated['kategori'] ?? 'Dokumentasi Kegiatan',
                        'tanggal' => $tanggal,
                        'is_active' => $isActive,
                        'created_by' => $userId,
                    ]);
                    $additionalCount++;
                }
            });
        }

        $message = $additionalCount > 0
            ? "Foto berhasil diperbarui dan menambahkan {$additionalCount} foto baru sekaligus."
            : 'Foto galeri kegiatan berhasil diperbarui.';

        return redirect()
            ->route('admin.events.gallery.index')
            ->with('success', $message);
    }

    public function destroy(GaleriKegiatan $galeriKegiatan): RedirectResponse
    {
        if ($galeriKegiatan->foto && Storage::disk('public')->exists($galeriKegiatan->foto)) {
            Storage::disk('public')->delete($galeriKegiatan->foto);
        }

        $galeriKegiatan->delete();

        return redirect()
            ->route('admin.events.gallery.index')
            ->with('success', 'Foto galeri kegiatan berhasil dihapus.');
    }

    public function bulkDestroy(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'ids' => ['required', 'array', 'min:1'],
            'ids.*' => ['integer', 'exists:galeri_kegiatans,id'],
        ], [
            'ids.required' => 'Pilih setidaknya satu foto untuk dihapus.',
        ]);

        $items = GaleriKegiatan::whereIn('id', $validated['ids'])->get();
        $count = 0;

        foreach ($items as $item) {
            if ($item->foto && Storage::disk('public')->exists($item->foto)) {
                Storage::disk('public')->delete($item->foto);
            }
            $item->delete();
            $count++;
        }

        return redirect()
            ->route('admin.events.gallery.index')
            ->with('success', "Berhasil menghapus {$count} foto dari galeri kegiatan.");
    }

    public function toggleStatus(GaleriKegiatan $galeriKegiatan): RedirectResponse
    {
        $galeriKegiatan->update([
            'is_active' => ! $galeriKegiatan->is_active,
        ]);

        $statusText = $galeriKegiatan->is_active ? 'ditampilkan di homepage' : 'disembunyikan dari homepage';

        return redirect()
            ->route('admin.events.gallery.index')
            ->with('success', "Foto galeri berhasil {$statusText}.");
    }
}

