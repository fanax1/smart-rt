import AdminLayout from '@/Layouts/AdminLayout';
import { Head, router, useForm } from '@inertiajs/react';
import {
    AlertCircle,
    Calendar,
    CheckCircle,
    CheckSquare,
    Eye,
    EyeOff,
    ImagePlus,
    Images,
    Pencil,
    Plus,
    Search,
    Square,
    Trash2,
    UploadCloud,
    X,
    XCircle,
} from 'lucide-react';
import { FormEvent, useEffect, useRef, useState } from 'react';

// ─── Types ───────────────────────────────────────────────────────────────────

type GaleriItem = {
    id: number;
    kegiatan_id: number | null;
    kegiatan_judul: string | null;
    judul: string;
    deskripsi: string | null;
    foto: string;
    foto_url: string;
    kategori: string;
    tanggal: string | null;
    tanggal_formatted: string;
    is_active: boolean;
    created_at: string;
};

type KegiatanOption = {
    id: number;
    judul: string;
    kategori: string | null;
    tanggal: string | null;
};

type Props = {
    galeris: GaleriItem[];
    kegiatans: KegiatanOption[];
    availableCategories: string[];
    filters: { search: string; kategori: string; status: string };
    stats: { total: number; active: number; inactive: number; with_event: number };
    flash?: { success?: string | null; error?: string | null };
};

type PreviewFile = {
    file: File;
    url: string;
    id: string;
};

// ─── Default form data ────────────────────────────────────────────────────────

function defaultFormData() {
    return {
        _method: 'post' as string,
        judul: '',
        deskripsi: '',
        foto: null as File | null,
        fotos: [] as File[],
        kegiatan_id: '' as string | number,
        kategori: 'Dokumentasi Kegiatan',
        tanggal: new Date().toISOString().split('T')[0],
        is_active: true as boolean,
    };
}

// ─── Helper functions ─────────────────────────────────────────────────────────

const labelCls = 'mb-1.5 block text-xs font-bold uppercase tracking-wider text-slate-600';
const inputCls =
    'w-full rounded-xl border border-slate-200 bg-slate-50 px-3 py-2.5 text-slate-900 placeholder-slate-400 focus:bg-white focus:outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 transition text-sm';

function StatCard({ label, value, color }: { label: string; value: number; color: string }) {
    return (
        <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-sm">
            <p className="text-xs font-bold uppercase tracking-wider text-slate-500">{label}</p>
            <p className={`mt-1.5 text-3xl font-black ${color}`}>{value}</p>
        </div>
    );
}

function Flash({ msg, type }: { msg: string; type: 'success' | 'error' }) {
    return (
        <div
            className={`mb-5 flex items-center gap-3 rounded-xl px-4 py-3 text-sm font-bold ${
                type === 'success'
                    ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                    : 'bg-red-50 text-red-700 border border-red-200'
            }`}
        >
            {type === 'success' ? <CheckCircle size={16} /> : <XCircle size={16} />}
            {msg}
        </div>
    );
}

// ─── Main Page ────────────────────────────────────────────────────────────────

export default function GaleriKegiatan({
    galeris,
    kegiatans,
    availableCategories,
    filters,
    stats,
    flash,
}: Props) {
    const [showForm, setShowForm] = useState(false);
    const [editingItem, setEditingItem] = useState<GaleriItem | null>(null);
    const [singlePreview, setSinglePreview] = useState<string | null>(null);
    const [multiplePreviews, setMultiplePreviews] = useState<PreviewFile[]>([]);
    const [search, setSearch] = useState(filters.search || '');
    const [filterKategori, setFilterKategori] = useState(filters.kategori || 'all');
    const [filterStatus, setFilterStatus] = useState(filters.status || 'all');
    const [isDragging, setIsDragging] = useState(false);

    // Multi-select bulk deletion
    const [isSelectMode, setIsSelectMode] = useState(false);
    const [selectedIds, setSelectedIds] = useState<number[]>([]);
    const [isBulkDeleting, setIsBulkDeleting] = useState(false);

    const fileInputRef = useRef<HTMLInputElement>(null);
    const multiFileInputRef = useRef<HTMLInputElement>(null);

    const form = useForm(defaultFormData());

    // Apply filters with debounce
    useEffect(() => {
        const timer = setTimeout(() => applyFilters(), 400);
        return () => clearTimeout(timer);
        // eslint-disable-next-line react-hooks/exhaustive-deps
    }, [search]);

    function applyFilters(overrides: Partial<typeof filters> = {}) {
        const params: Record<string, string> = {};
        const s = overrides.search ?? search;
        const k = overrides.kategori ?? filterKategori;
        const st = overrides.status ?? filterStatus;
        if (s) params.search = s;
        if (k !== 'all') params.kategori = k;
        if (st !== 'all') params.status = st;
        router.get('/admin/events/gallery', params, {
            preserveState: true,
            preserveScroll: true,
            replace: true,
        });
    }

    function cleanupPreviews() {
        multiplePreviews.forEach((p) => URL.revokeObjectURL(p.url));
        setMultiplePreviews([]);
        if (singlePreview && !editingItem) {
            URL.revokeObjectURL(singlePreview);
        }
        setSinglePreview(null);
    }

    function openCreate() {
        cleanupPreviews();
        setEditingItem(null);
        form.reset();
        form.setData(defaultFormData());
        form.clearErrors();
        if (fileInputRef.current) fileInputRef.current.value = '';
        if (multiFileInputRef.current) multiFileInputRef.current.value = '';
        setShowForm(true);
    }

    // Pre-fill form when user clicks "+ Foto" on a card to add more photos to the same event
    function openAddMoreToEvent(item: GaleriItem) {
        cleanupPreviews();
        setEditingItem(null);
        form.reset();
        form.clearErrors();
        form.setData({
            ...defaultFormData(),
            judul: item.judul,
            deskripsi: item.deskripsi || '',
            kegiatan_id: item.kegiatan_id ?? '',
            kategori: item.kategori || 'Dokumentasi Kegiatan',
            tanggal: item.tanggal || new Date().toISOString().split('T')[0],
            is_active: item.is_active,
        });
        if (fileInputRef.current) fileInputRef.current.value = '';
        if (multiFileInputRef.current) multiFileInputRef.current.value = '';
        setShowForm(true);
    }

    function openEdit(item: GaleriItem) {
        cleanupPreviews();
        setEditingItem(item);
        form.clearErrors();
        form.setData({
            _method: 'POST',
            judul: item.judul,
            deskripsi: item.deskripsi || '',
            foto: null,
            fotos: [],
            kegiatan_id: item.kegiatan_id ?? '',
            kategori: item.kategori || 'Dokumentasi Kegiatan',
            tanggal: item.tanggal || '',
            is_active: item.is_active,
        });
        setSinglePreview(item.foto_url);
        if (fileInputRef.current) fileInputRef.current.value = '';
        if (multiFileInputRef.current) multiFileInputRef.current.value = '';
        setShowForm(true);
    }

    function closeForm() {
        setShowForm(false);
        setEditingItem(null);
        cleanupPreviews();
        form.reset();
    }

    // Handle multiple file additions (append new files up to 20 total)
    function handleMultipleFiles(filesList: FileList | File[]) {
        const incoming = Array.from(filesList).filter((f) => f.type.startsWith('image/'));
        if (incoming.length === 0) return;

        const currentFiles = form.data.fotos || [];
        const combined = [...currentFiles, ...incoming].slice(0, 20);

        form.setData('fotos', combined);

        // Generate previews for newly added files
        const newPreviews: PreviewFile[] = combined.map((file, idx) => ({
            file,
            url: URL.createObjectURL(file),
            id: `${file.name}-${file.size}-${idx}`,
        }));

        // Clean previous object URLs
        multiplePreviews.forEach((p) => URL.revokeObjectURL(p.url));
        setMultiplePreviews(newPreviews);
    }

    function removeSelectedFile(index: number) {
        const updated = (form.data.fotos || []).filter((_, i) => i !== index);
        form.setData('fotos', updated);

        if (multiplePreviews[index]) {
            URL.revokeObjectURL(multiplePreviews[index].url);
        }
        setMultiplePreviews((prev) => prev.filter((_, i) => i !== index));
    }

    // Single file change (Edit mode main photo replacement)
    function handleSingleFileChange(e: React.ChangeEvent<HTMLInputElement>) {
        const file = e.target.files?.[0] || null;
        form.setData('foto', file);
        if (file) {
            const url = URL.createObjectURL(file);
            setSinglePreview(url);
        }
    }

    function handleSubmit(e: FormEvent) {
        e.preventDefault();

        if (editingItem) {
            form.post(`/admin/events/gallery/${editingItem.id}`, {
                forceFormData: true,
                preserveScroll: true,
                onSuccess: () => closeForm(),
            });
        } else {
            if (!form.data.fotos || form.data.fotos.length === 0) {
                form.setError('fotos' as any, 'Pilih minimal satu foto untuk diunggah.');
                return;
            }
            form.post('/admin/events/gallery', {
                forceFormData: true,
                preserveScroll: true,
                onSuccess: () => closeForm(),
            });
        }
    }

    function handleDelete(item: GaleriItem) {
        if (!confirm(`Hapus foto "${item.judul}"? Tindakan ini tidak dapat dibatalkan.`)) return;
        router.delete(`/admin/events/gallery/${item.id}`, { preserveScroll: true });
    }

    function handleToggle(item: GaleriItem) {
        router.patch(`/admin/events/gallery/${item.id}/toggle`, {}, { preserveScroll: true });
    }

    // Bulk selection handlers
    function toggleSelectId(id: number) {
        setSelectedIds((prev) =>
            prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
        );
    }

    function handleSelectAll() {
        if (selectedIds.length === galeris.length) {
            setSelectedIds([]);
        } else {
            setSelectedIds(galeris.map((g) => g.id));
        }
    }

    function handleBulkDelete() {
        if (selectedIds.length === 0) return;
        if (
            !confirm(
                `Hapus ${selectedIds.length} foto yang dipilih? Tindakan ini tidak dapat dibatalkan.`
            )
        )
            return;

        setIsBulkDeleting(true);
        router.post(
            '/admin/events/gallery/bulk-destroy',
            { ids: selectedIds },
            {
                preserveScroll: true,
                onFinish: () => {
                    setIsBulkDeleting(false);
                    setSelectedIds([]);
                    setIsSelectMode(false);
                },
            }
        );
    }

    const kategoris = [
        'Dokumentasi Kegiatan',
        'Rapat',
        'Sosial',
        'Olahraga',
        'Kebersihan',
        'Perayaan',
        'Lainnya',
    ];
    const allKategoris = Array.from(new Set([...kategoris, ...availableCategories]));

    return (
        <AdminLayout activeMenu="gallery">
            <Head title="Galeri Kegiatan" />

            <div className="min-h-screen bg-slate-50 px-4 py-8 sm:px-6 lg:px-8">
                <div className="mx-auto max-w-7xl space-y-6">

                    {/* Header */}
                    <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h1 className="text-2xl font-black text-slate-900">Galeri Kegiatan</h1>
                            <p className="mt-1 text-sm text-slate-500">
                                Kelola foto dokumentasi kegiatan RT untuk ditampilkan di homepage.
                            </p>
                        </div>
                        <div className="flex items-center gap-2.5">
                            {galeris.length > 0 && (
                                <button
                                    type="button"
                                    onClick={() => {
                                        setIsSelectMode(!isSelectMode);
                                        setSelectedIds([]);
                                    }}
                                    className={`flex items-center gap-1.5 rounded-xl border px-3.5 py-2.5 text-xs font-bold transition shadow-sm ${
                                        isSelectMode
                                            ? 'border-emerald-600 bg-emerald-50 text-emerald-700'
                                            : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50'
                                    }`}
                                >
                                    <CheckSquare size={15} />
                                    {isSelectMode ? 'Keluar Mode Pilih' : 'Pilih Banyak'}
                                </button>
                            )}

                            <button
                                onClick={openCreate}
                                className="flex items-center gap-2 rounded-xl bg-emerald-600 px-4 py-2.5 text-sm font-bold text-white hover:bg-emerald-700 transition shadow-sm"
                            >
                                <Plus size={16} />
                                Tambah Foto Sekaligus
                            </button>
                        </div>
                    </div>

                    {/* Flash Messages */}
                    {flash?.success && <Flash msg={flash.success} type="success" />}
                    {flash?.error && <Flash msg={flash.error} type="error" />}

                    {/* Stats */}
                    <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">
                        <StatCard label="Total Foto" value={stats.total} color="text-slate-900" />
                        <StatCard label="Aktif di Web" value={stats.active} color="text-emerald-700" />
                        <StatCard label="Nonaktif" value={stats.inactive} color="text-slate-500" />
                        <StatCard label="Terhubung Event" value={stats.with_event} color="text-blue-700" />
                    </div>

                    {/* Bulk Actions Floating Bar */}
                    {isSelectMode && (
                        <div className="sticky top-4 z-20 flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-emerald-200 bg-emerald-50/95 p-4 shadow-lg backdrop-blur-sm">
                            <div className="flex items-center gap-3">
                                <button
                                    type="button"
                                    onClick={handleSelectAll}
                                    className="flex items-center gap-1.5 text-xs font-bold text-emerald-800 hover:text-emerald-950"
                                >
                                    {selectedIds.length === galeris.length ? (
                                        <CheckSquare size={16} className="text-emerald-700" />
                                    ) : (
                                        <Square size={16} className="text-slate-400" />
                                    )}
                                    <span>
                                        {selectedIds.length === galeris.length
                                            ? 'Batalkan Semua'
                                            : 'Pilih Semua'}
                                    </span>
                                </button>
                                <span className="h-4 w-px bg-emerald-200" />
                                <span className="text-xs font-bold text-slate-700">
                                    <strong className="text-emerald-800">{selectedIds.length}</strong> dari{' '}
                                    {galeris.length} foto dipilih
                                </span>
                            </div>

                            <div className="flex items-center gap-2">
                                <button
                                    type="button"
                                    disabled={selectedIds.length === 0 || isBulkDeleting}
                                    onClick={handleBulkDelete}
                                    className="flex items-center gap-1.5 rounded-xl bg-red-600 px-3.5 py-1.5 text-xs font-bold text-white shadow-sm hover:bg-red-700 transition disabled:opacity-50"
                                >
                                    <Trash2 size={14} />
                                    {isBulkDeleting
                                        ? 'Menghapus...'
                                        : `Hapus (${selectedIds.length}) Foto`}
                                </button>
                                <button
                                    type="button"
                                    onClick={() => {
                                        setIsSelectMode(false);
                                        setSelectedIds([]);
                                    }}
                                    className="rounded-xl border border-slate-300 bg-white px-3 py-1.5 text-xs font-bold text-slate-600 hover:bg-slate-100 transition"
                                >
                                    Batal
                                </button>
                            </div>
                        </div>
                    )}

                    {/* Filter bar */}
                    <div className="flex flex-wrap gap-3">
                        <div className="relative flex-1 min-w-[200px]">
                            <Search
                                size={16}
                                className="absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400"
                            />
                            <input
                                type="text"
                                placeholder="Cari judul, deskripsi, kategori..."
                                value={search}
                                onChange={(e) => setSearch(e.target.value)}
                                className="w-full rounded-xl border border-slate-200 bg-white pl-10 pr-4 py-2.5 text-sm text-slate-900 placeholder-slate-400 focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500 focus:outline-none"
                            />
                        </div>
                        <select
                            value={filterKategori}
                            onChange={(e) => {
                                setFilterKategori(e.target.value);
                                applyFilters({ kategori: e.target.value });
                            }}
                            className="rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm font-bold text-slate-700 focus:border-emerald-500 focus:outline-none"
                        >
                            <option value="all">Semua Kategori</option>
                            {allKategoris.map((k) => (
                                <option key={k} value={k}>
                                    {k}
                                </option>
                            ))}
                        </select>
                        <select
                            value={filterStatus}
                            onChange={(e) => {
                                setFilterStatus(e.target.value);
                                applyFilters({ status: e.target.value });
                            }}
                            className="rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm font-bold text-slate-700 focus:border-emerald-500 focus:outline-none"
                        >
                            <option value="all">Semua Status</option>
                            <option value="active">Aktif</option>
                            <option value="inactive">Nonaktif</option>
                        </select>
                    </div>

                    {/* Gallery Grid */}
                    {galeris.length === 0 ? (
                        <div className="flex flex-col items-center justify-center rounded-2xl border border-dashed border-slate-300 bg-white py-20 text-center">
                            <Images size={40} className="mb-3 text-slate-300" />
                            <p className="text-sm font-bold text-slate-500">
                                Belum ada foto galeri kegiatan.
                            </p>
                            <p className="mt-1 text-xs text-slate-400">
                                Klik "Tambah Foto Sekaligus" untuk mulai mengunggah banyak foto secara bersamaan.
                            </p>
                        </div>
                    ) : (
                        <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
                            {galeris.map((item) => (
                                <GaleriCard
                                    key={item.id}
                                    item={item}
                                    isSelectMode={isSelectMode}
                                    isSelected={selectedIds.includes(item.id)}
                                    onSelectToggle={() => toggleSelectId(item.id)}
                                    onAddMore={() => openAddMoreToEvent(item)}
                                    onEdit={() => openEdit(item)}
                                    onDelete={() => handleDelete(item)}
                                    onToggle={() => handleToggle(item)}
                                />
                            ))}
                        </div>
                    )}
                </div>
            </div>

            {/* Form Slide-in Panel */}
            {showForm && (
                <div className="fixed inset-0 z-50 flex justify-end">
                    <div
                        className="fixed inset-0 bg-slate-900/40 backdrop-blur-sm"
                        onClick={closeForm}
                    />
                    <div className="relative h-full w-full max-w-xl overflow-y-auto bg-white border-l border-slate-200 shadow-2xl">
                        {/* Hidden Multi-file input (triggered by buttons or dropzone) */}
                        <input
                            ref={multiFileInputRef}
                            type="file"
                            multiple
                            accept=".jpg,.jpeg,.png,.webp"
                            className="hidden"
                            onChange={(e) => {
                                if (e.target.files) {
                                    handleMultipleFiles(e.target.files);
                                }
                            }}
                        />

                        {/* Panel header */}
                        <div className="sticky top-0 z-10 flex items-center justify-between border-b border-slate-200 bg-white px-6 py-4">
                            <div>
                                <h2 className="text-base font-black text-slate-900">
                                    {editingItem
                                        ? 'Edit / Tambah Foto Galeri'
                                        : 'Tambah Foto Galeri (Bisa Banyak Sekaligus)'}
                                </h2>
                                <p className="mt-0.5 text-xs text-slate-500">
                                    {editingItem
                                        ? `Kelola foto "${editingItem.judul}" atau tambahkan foto baru ke kegiatan ini.`
                                        : 'Pilih beberapa foto sekaligus untuk dimasukkan ke galeri kegiatan.'}
                                </p>
                            </div>
                            <button
                                type="button"
                                onClick={closeForm}
                                className="rounded-xl p-2 text-slate-400 hover:text-slate-700 hover:bg-slate-100 transition"
                            >
                                <X size={20} />
                            </button>
                        </div>

                        {/* Form Body */}
                        <form onSubmit={handleSubmit} className="space-y-5 p-6">

                            {/* SECTION: FOTO INPUT */}
                            {editingItem ? (
                                /* EDIT MODE: Shows current photo AND allows adding multiple new photos to this item! */
                                <div className="space-y-4 rounded-2xl border border-slate-200 bg-slate-50/70 p-4">
                                    {/* 1. Foto Saat Ini */}
                                    <div>
                                        <div className="flex items-center justify-between mb-1.5">
                                            <label className="text-xs font-bold uppercase tracking-wider text-slate-700">
                                                Foto Utama Saat Ini
                                            </label>
                                            <span className="text-[10px] font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-full border border-emerald-200">
                                                Tersimpan
                                            </span>
                                        </div>

                                        {singlePreview && (
                                            <div className="mb-2.5 overflow-hidden rounded-xl border border-slate-200 bg-slate-100 max-h-52 shadow-sm">
                                                <img
                                                    src={singlePreview}
                                                    alt="Foto Saat Ini"
                                                    className="h-44 w-full object-cover"
                                                />
                                            </div>
                                        )}

                                        <div className="space-y-1">
                                            <label className="text-[11px] font-bold text-slate-600">
                                                Ganti foto utama ini (opsional):
                                            </label>
                                            <input
                                                ref={fileInputRef}
                                                type="file"
                                                accept=".jpg,.jpeg,.png,.webp"
                                                onChange={handleSingleFileChange}
                                                className="block w-full rounded-xl border border-slate-200 bg-white px-3 py-1.5 text-xs text-slate-700 file:mr-3 file:rounded-lg file:border-0 file:bg-slate-700 file:px-3 file:py-1 file:text-xs file:font-bold file:text-white hover:file:bg-slate-800 cursor-pointer"
                                            />
                                        </div>
                                    </div>

                                    {/* 2. Tambah Foto Tambahan Sekaligus */}
                                    <div className="border-t border-slate-200 pt-3 space-y-2">
                                        <div className="flex items-center justify-between">
                                            <label className="text-xs font-bold uppercase tracking-wider text-emerald-800 flex items-center gap-1.5">
                                                <ImagePlus size={15} />
                                                Tambah Foto Baru ke Kegiatan Ini (Bisa Banyak):
                                            </label>
                                            <span className="text-[11px] font-bold text-slate-500">
                                                {multiplePreviews.length} / 20 foto
                                            </span>
                                        </div>

                                        {/* Multi-upload dropzone & button */}
                                        <div
                                            onDragOver={(e) => {
                                                e.preventDefault();
                                                setIsDragging(true);
                                            }}
                                            onDragLeave={() => setIsDragging(false)}
                                            onDrop={(e) => {
                                                e.preventDefault();
                                                setIsDragging(false);
                                                if (e.dataTransfer.files) {
                                                    handleMultipleFiles(e.dataTransfer.files);
                                                }
                                            }}
                                            onClick={() => multiFileInputRef.current?.click()}
                                            className={`group relative flex cursor-pointer flex-col items-center justify-center rounded-xl border-2 border-dashed p-4 text-center transition ${
                                                isDragging
                                                    ? 'border-emerald-500 bg-emerald-100/50'
                                                    : multiplePreviews.length > 0
                                                    ? 'border-emerald-300 bg-white hover:border-emerald-500'
                                                    : 'border-slate-300 bg-white hover:border-emerald-500'
                                            }`}
                                        >
                                            <div className="flex items-center gap-2 text-emerald-700 font-bold text-xs">
                                                <UploadCloud size={18} />
                                                <span>Klik di sini untuk memilih banyak foto baru</span>
                                            </div>
                                            <p className="mt-1 text-[11px] text-slate-500">
                                                Bisa pilih sekaligus banyak foto (JPG, PNG, WEBP).
                                            </p>
                                        </div>

                                        {/* Previews of newly selected additional photos */}
                                        {multiplePreviews.length > 0 && (
                                            <div className="space-y-2 pt-1">
                                                <div className="grid grid-cols-3 gap-2 sm:grid-cols-4 max-h-48 overflow-y-auto p-1 rounded-xl border border-slate-200 bg-white">
                                                    {multiplePreviews.map((item, index) => (
                                                        <div
                                                            key={item.id}
                                                            className="group relative aspect-square overflow-hidden rounded-lg border border-slate-200 bg-slate-50 shadow-sm"
                                                        >
                                                            <img
                                                                src={item.url}
                                                                alt={item.file.name}
                                                                className="h-full w-full object-cover"
                                                            />
                                                            <span className="absolute bottom-1 left-1 rounded bg-black/60 px-1 py-0.5 text-[8px] font-bold text-white">
                                                                +#{index + 1}
                                                            </span>
                                                            <button
                                                                type="button"
                                                                onClick={(e) => {
                                                                    e.stopPropagation();
                                                                    removeSelectedFile(index);
                                                                }}
                                                                className="absolute top-1 right-1 flex h-5 w-5 items-center justify-center rounded-full bg-red-600 text-white shadow hover:bg-red-700 transition"
                                                            >
                                                                <X size={11} />
                                                            </button>
                                                        </div>
                                                    ))}
                                                </div>
                                                <p className="text-[11px] font-bold text-emerald-700">
                                                    ✓ {multiplePreviews.length} foto baru siap ditambahkan saat disimpan.
                                                </p>
                                            </div>
                                        )}
                                    </div>
                                </div>
                            ) : (
                                /* CREATE MODE: Multi-upload */
                                <div className="space-y-3">
                                    <div className="flex items-center justify-between">
                                        <label className={labelCls}>
                                            Pilih Foto Kegiatan <span className="text-red-500">*</span>
                                        </label>
                                        <span className="text-[11px] font-bold text-slate-500">
                                            {multiplePreviews.length} / 20 foto
                                        </span>
                                    </div>

                                    {/* Drag & Drop Area */}
                                    <div
                                        onDragOver={(e) => {
                                            e.preventDefault();
                                            setIsDragging(true);
                                        }}
                                        onDragLeave={() => setIsDragging(false)}
                                        onDrop={(e) => {
                                            e.preventDefault();
                                            setIsDragging(false);
                                            if (e.dataTransfer.files) {
                                                handleMultipleFiles(e.dataTransfer.files);
                                            }
                                        }}
                                        onClick={() => multiFileInputRef.current?.click()}
                                        className={`group relative flex cursor-pointer flex-col items-center justify-center rounded-2xl border-2 border-dashed p-6 text-center transition ${
                                            isDragging
                                                ? 'border-emerald-500 bg-emerald-50/70'
                                                : multiplePreviews.length > 0
                                                ? 'border-emerald-300 bg-emerald-50/20 hover:border-emerald-500 hover:bg-emerald-50/40'
                                                : 'border-slate-300 bg-slate-50 hover:border-emerald-500 hover:bg-white'
                                        }`}
                                    >
                                        <div className="flex h-12 w-12 items-center justify-center rounded-2xl bg-emerald-100 text-emerald-700 group-hover:scale-105 transition duration-200">
                                            <UploadCloud size={24} />
                                        </div>

                                        <p className="mt-3 text-sm font-bold text-slate-800">
                                            Klik untuk memilih banyak foto atau seret ke sini
                                        </p>
                                        <p className="mt-1 text-xs text-slate-500 leading-relaxed">
                                            Bisa pilih 1 hingga 20 foto sekaligus. Format: JPG, JPEG, PNG, WEBP (Maks 5 MB per foto).
                                        </p>

                                        <button
                                            type="button"
                                            onClick={(e) => {
                                                e.stopPropagation();
                                                multiFileInputRef.current?.click();
                                            }}
                                            className="mt-3 inline-flex items-center gap-1.5 rounded-xl bg-emerald-600 px-4 py-2 text-xs font-bold text-white shadow-sm hover:bg-emerald-700 transition"
                                        >
                                            <ImagePlus size={15} />
                                            Buka File Explorer & Pilih Banyak Foto
                                        </button>
                                    </div>

                                    {/* Preview Thumbnails Grid */}
                                    {multiplePreviews.length > 0 && (
                                        <div className="space-y-2 pt-2">
                                            <div className="flex items-center justify-between">
                                                <p className="text-xs font-bold uppercase tracking-wider text-emerald-800">
                                                    Foto Terpilih ({multiplePreviews.length})
                                                </p>
                                                <button
                                                    type="button"
                                                    onClick={() => multiFileInputRef.current?.click()}
                                                    className="flex items-center gap-1 text-xs font-bold text-emerald-700 hover:underline"
                                                >
                                                    <ImagePlus size={14} />
                                                    Tambah Foto Lagi
                                                </button>
                                            </div>

                                            <div className="grid grid-cols-3 gap-2.5 sm:grid-cols-4 max-h-60 overflow-y-auto p-1 rounded-xl border border-slate-200 bg-slate-50">
                                                {multiplePreviews.map((item, index) => (
                                                    <div
                                                        key={item.id}
                                                        className="group relative aspect-square overflow-hidden rounded-xl border border-slate-200 bg-white shadow-sm"
                                                    >
                                                        <img
                                                            src={item.url}
                                                            alt={item.file.name}
                                                            className="h-full w-full object-cover"
                                                        />
                                                        {/* Number badge */}
                                                        <span className="absolute bottom-1 left-1 rounded bg-black/60 px-1.5 py-0.5 text-[9px] font-bold text-white">
                                                            #{index + 1}
                                                        </span>
                                                        {/* Remove button */}
                                                        <button
                                                            type="button"
                                                            onClick={(e) => {
                                                                e.stopPropagation();
                                                                removeSelectedFile(index);
                                                            }}
                                                            title="Hapus foto ini dari pilihan"
                                                            className="absolute top-1 right-1 flex h-6 w-6 items-center justify-center rounded-full bg-red-600 text-white shadow-md hover:bg-red-700 transition"
                                                        >
                                                            <X size={13} />
                                                        </button>
                                                    </div>
                                                ))}
                                            </div>

                                            <div className="flex items-start gap-2 rounded-xl bg-blue-50/70 p-2.5 border border-blue-200 text-blue-800">
                                                <AlertCircle size={15} className="mt-0.5 shrink-0 text-blue-600" />
                                                <p className="text-[11px] leading-relaxed">
                                                    Semua {multiplePreviews.length} foto akan disimpan sekaligus dengan judul, kegiatan, dan kategori yang Anda isi di bawah.
                                                </p>
                                            </div>
                                        </div>
                                    )}

                                    {form.errors.fotos && (
                                        <p className="mt-1 text-xs text-red-600">{form.errors.fotos}</p>
                                    )}
                                </div>
                            )}

                            {/* Judul Kegiatan / Foto */}
                            <div>
                                <label className={labelCls}>
                                    Judul Dokumentasi <span className="text-red-500">*</span>
                                </label>
                                <input
                                    type="text"
                                    value={form.data.judul}
                                    onChange={(e) => form.setData('judul', e.target.value)}
                                    className={inputCls}
                                    placeholder="Contoh: Gotong Royong RT 05 - Bersih Lingkungan"
                                />
                                <p className="mt-1 text-[11px] text-slate-500">
                                    {multiplePreviews.length > 1
                                        ? 'Judul ini akan disematkan ke semua foto yang diunggah bersamaan.'
                                        : 'Judul yang tampil pada galeri kegiatan.'}
                                </p>
                                {form.errors.judul && (
                                    <p className="mt-1 text-xs text-red-600">{form.errors.judul}</p>
                                )}
                            </div>

                            {/* Deskripsi */}
                            <div>
                                <label className={labelCls}>Deskripsi Singkat (Opsional)</label>
                                <textarea
                                    value={form.data.deskripsi}
                                    onChange={(e) => form.setData('deskripsi', e.target.value)}
                                    rows={3}
                                    className={inputCls}
                                    placeholder="Deskripsi kegiatan atau catatan dokumentasi..."
                                />
                                {form.errors.deskripsi && (
                                    <p className="mt-1 text-xs text-red-600">{form.errors.deskripsi}</p>
                                )}
                            </div>

                            {/* Kategori & Tanggal */}
                            <div className="grid grid-cols-2 gap-4">
                                <div>
                                    <label className={labelCls}>Kategori</label>
                                    <select
                                        value={form.data.kategori}
                                        onChange={(e) => form.setData('kategori', e.target.value)}
                                        className={inputCls}
                                    >
                                        {allKategoris.map((k) => (
                                            <option key={k} value={k}>
                                                {k}
                                            </option>
                                        ))}
                                    </select>
                                    {form.errors.kategori && (
                                        <p className="mt-1 text-xs text-red-600">{form.errors.kategori}</p>
                                    )}
                                </div>
                                <div>
                                    <label className={labelCls}>Tanggal Kegiatan</label>
                                    <input
                                        type="date"
                                        value={form.data.tanggal}
                                        onChange={(e) => form.setData('tanggal', e.target.value)}
                                        className={inputCls}
                                    />
                                    {form.errors.tanggal && (
                                        <p className="mt-1 text-xs text-red-600">{form.errors.tanggal}</p>
                                    )}
                                </div>
                            </div>

                            {/* Terhubung ke Kegiatan (opsional) */}
                            <div>
                                <label className={labelCls}>Terhubung ke Jadwal Kegiatan (Opsional)</label>
                                <select
                                    value={form.data.kegiatan_id}
                                    onChange={(e) => form.setData('kegiatan_id', e.target.value)}
                                    className={inputCls}
                                >
                                    <option value="">— Tidak terhubung ke jadwal kegiatan —</option>
                                    {kegiatans.map((k) => (
                                        <option key={k.id} value={k.id}>
                                            {k.judul} {k.tanggal ? `(${k.tanggal})` : ''}
                                        </option>
                                    ))}
                                </select>
                                {form.errors.kegiatan_id && (
                                    <p className="mt-1 text-xs text-red-600">{form.errors.kegiatan_id}</p>
                                )}
                            </div>

                            {/* Status Aktif */}
                            <div className="flex items-center gap-3 rounded-xl border border-slate-200 bg-slate-50 px-4 py-3">
                                <input
                                    type="checkbox"
                                    id="is_active"
                                    checked={!!form.data.is_active}
                                    onChange={(e) => form.setData('is_active', e.target.checked)}
                                    className="h-4 w-4 rounded border-slate-300 text-emerald-600 focus:ring-emerald-500"
                                />
                                <label
                                    htmlFor="is_active"
                                    className="text-sm font-bold text-slate-700 cursor-pointer"
                                >
                                    Tampilkan di galeri homepage (Aktif)
                                </label>
                            </div>

                            {/* Submit buttons */}
                            <div className="flex flex-col-reverse gap-3 border-t border-slate-200 pt-5 sm:flex-row sm:justify-end">
                                <button
                                    type="button"
                                    onClick={closeForm}
                                    className="w-full rounded-xl border border-slate-200 bg-white px-5 py-2.5 text-sm font-bold text-slate-700 hover:bg-slate-100 transition sm:w-auto"
                                >
                                    Batal
                                </button>
                                <button
                                    type="submit"
                                    disabled={form.processing}
                                    className="w-full rounded-xl bg-emerald-600 px-6 py-2.5 text-sm font-bold text-white hover:bg-emerald-700 transition disabled:opacity-60 sm:w-auto shadow-sm"
                                >
                                    {form.processing
                                        ? 'Menyimpan & Mengunggah...'
                                        : editingItem
                                        ? multiplePreviews.length > 0
                                            ? `Perbarui & Tambah ${multiplePreviews.length} Foto Baru`
                                            : 'Perbarui Foto'
                                        : multiplePreviews.length > 1
                                        ? `Unggah ${multiplePreviews.length} Foto Sekaligus`
                                        : 'Simpan Foto'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            )}
        </AdminLayout>
    );
}

// ─── Gallery Card ─────────────────────────────────────────────────────────────

function GaleriCard({
    item,
    isSelectMode,
    isSelected,
    onSelectToggle,
    onAddMore,
    onEdit,
    onDelete,
    onToggle,
}: {
    item: GaleriItem;
    isSelectMode?: boolean;
    isSelected?: boolean;
    onSelectToggle?: () => void;
    onAddMore?: () => void;
    onEdit: () => void;
    onDelete: () => void;
    onToggle: () => void;
}) {
    return (
        <div
            className={`group relative overflow-hidden rounded-2xl border bg-white shadow-sm transition hover:shadow-md ${
                isSelected ? 'border-emerald-500 ring-2 ring-emerald-500/20' : 'border-slate-200'
            }`}
        >
            {/* Photo */}
            <div className="relative h-48 overflow-hidden bg-slate-100">
                <img
                    src={item.foto_url}
                    alt={item.judul}
                    className="h-full w-full object-cover transition-transform duration-300 group-hover:scale-105"
                    onError={(e) => {
                        (e.currentTarget as HTMLImageElement).src =
                            'data:image/svg+xml,%3Csvg xmlns="http://www.w3.org/2000/svg" width="400" height="300" viewBox="0 0 400 300"%3E%3Crect width="400" height="300" fill="%23f1f5f9"/%3E%3Ctext x="200" y="150" text-anchor="middle" fill="%2394a3b8" font-size="14"%3EFoto tidak tersedia%3C/text%3E%3C/svg%3E';
                    }}
                />

                {/* Select checkbox if selectMode is active */}
                {isSelectMode && (
                    <div
                        onClick={(e) => {
                            e.stopPropagation();
                            onSelectToggle?.();
                        }}
                        className="absolute top-2 left-2 z-10 cursor-pointer rounded-lg bg-white/90 p-1.5 shadow backdrop-blur-sm hover:bg-white"
                    >
                        {isSelected ? (
                            <CheckSquare size={18} className="text-emerald-600" />
                        ) : (
                            <Square size={18} className="text-slate-400 hover:text-slate-600" />
                        )}
                    </div>
                )}

                {/* Status badge */}
                <div className="absolute top-2 right-2">
                    <span
                        className={`rounded-full px-2.5 py-1 text-[10px] font-black ${
                            item.is_active
                                ? 'bg-emerald-600 text-white'
                                : 'bg-slate-900/70 text-white'
                        }`}
                    >
                        {item.is_active ? 'Aktif' : 'Nonaktif'}
                    </span>
                </div>
            </div>

            {/* Content */}
            <div className="p-4 space-y-2">
                <h3 className="text-sm font-black text-slate-900 leading-tight line-clamp-2">
                    {item.judul}
                </h3>
                {item.deskripsi && (
                    <p className="text-xs text-slate-500 leading-relaxed line-clamp-2">
                        {item.deskripsi}
                    </p>
                )}
                <div className="flex flex-wrap gap-1.5 pt-1">
                    <span className="rounded-full bg-blue-50 px-2 py-0.5 text-[10px] font-bold text-blue-700 border border-blue-100">
                        {item.kategori}
                    </span>
                    {item.kegiatan_judul && (
                        <span className="rounded-full bg-purple-50 px-2 py-0.5 text-[10px] font-bold text-purple-700 border border-purple-100 max-w-[140px] truncate">
                            {item.kegiatan_judul}
                        </span>
                    )}
                </div>
                <div className="flex items-center gap-1 text-[10px] text-slate-400">
                    <Calendar size={10} />
                    <span>{item.tanggal_formatted}</span>
                </div>
            </div>

            {/* Action buttons */}
            <div className="flex border-t border-slate-100 text-xs">
                <button
                    onClick={onAddMore}
                    title="Tambah foto lain ke kegiatan ini"
                    className="flex flex-1 items-center justify-center gap-1 py-2.5 font-bold text-slate-600 hover:bg-emerald-50 hover:text-emerald-700 transition border-r border-slate-100"
                >
                    <ImagePlus size={13} className="text-emerald-600" />
                    + Foto
                </button>
                <button
                    onClick={onEdit}
                    title="Edit Data / Foto"
                    className="flex flex-1 items-center justify-center gap-1 py-2.5 font-bold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition border-r border-slate-100"
                >
                    <Pencil size={13} />
                    Edit
                </button>
                <button
                    onClick={onToggle}
                    title={item.is_active ? 'Nonaktifkan' : 'Aktifkan'}
                    className="flex items-center justify-center px-3 py-2.5 text-slate-400 hover:bg-slate-50 hover:text-slate-700 transition border-r border-slate-100"
                >
                    {item.is_active ? <EyeOff size={13} /> : <Eye size={13} />}
                </button>
                <button
                    onClick={onDelete}
                    title="Hapus"
                    className="flex items-center justify-center px-3 py-2.5 text-slate-400 hover:bg-red-50 hover:text-red-600 transition"
                >
                    <Trash2 size={13} />
                </button>
            </div>
        </div>
    );
}
