# Orca Scribe

Skill dan template sederhana untuk mencatat jurnal kerja lewat agent di Orca. Orca perlu dipasang terpisah; repo ini hanya menyediakan skill dan format jurnal.

## Cara pakai

1. Jalankan `git clone https://github.com/Hytam-Tech/orca-scribe.git` lalu buka folder `orca-scribe` di Orca.
2. Minta agent: “Buat jurnal kerja hari ini dari pekerjaan kita.”
3. Jurnal tersimpan di `journal/YYYY/MM/YYYY-MM-DD.md`.

Skill ada di `.agents/skills/orca-scribe/`. Jika Orca kamu tidak memuat skill dari repo yang sedang dibuka, salin folder itu ke direktori skill yang dikonfigurasi untuk agent-mu.

Catatan jurnal diabaikan oleh Git secara default agar tidak ikut ter-commit tanpa sengaja. Gunakan repo jurnal privat jika ingin menyinkronkan atau menyimpan riwayat catatan.

## Isi repo

- `.agents/skills/orca-scribe/SKILL.md` — aturan membuat dan memperbarui jurnal
- `templates/daily.md` — format jurnal harian
