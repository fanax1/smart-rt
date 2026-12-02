<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('galeri_kegiatans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kegiatan_id')
                ->nullable()
                ->constrained('kegiatans')
                ->nullOnDelete();
            $table->string('judul');
            $table->text('deskripsi')->nullable();
            $table->string('foto');
            $table->string('kategori', 100)->nullable()->default('Dokumentasi Kegiatan');
            $table->date('tanggal')->nullable();
            $table->boolean('is_active')->default(true);
            $table->foreignId('created_by')
                ->nullable()
                ->constrained('users')
                ->nullOnDelete();
            $table->timestamps();

            $table->index('is_active');
            $table->index('tanggal');
            $table->index('kegiatan_id');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('galeri_kegiatans');
    }
};

