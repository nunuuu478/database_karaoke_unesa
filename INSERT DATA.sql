TRUNCATE TABLE Pembayaran CASCADE;
TRUNCATE TABLE TransaksiMenu CASCADE;
TRUNCATE TABLE Transaksi CASCADE;
TRUNCATE TABLE ReservasiRoom CASCADE;
TRUNCATE TABLE Reservasi CASCADE;
TRUNCATE TABLE Playlist_Room CASCADE;
TRUNCATE TABLE Playlist_Lagu CASCADE;
TRUNCATE TABLE Playlist CASCADE;
TRUNCATE TABLE Menu CASCADE;
TRUNCATE TABLE Room CASCADE;
TRUNCATE TABLE TabelKaryawan CASCADE;
TRUNCATE TABLE Lagu CASCADE;
TRUNCATE TABLE Pelanggan CASCADE;

ALTER SEQUENCE Pelanggan_PelangganID_seq RESTART WITH 1;
ALTER SEQUENCE Lagu_ID_Lagu_seq RESTART WITH 1;
ALTER SEQUENCE TabelKaryawan_ID_Karyawan_seq RESTART WITH 1;
ALTER SEQUENCE Room_RoomID_seq RESTART WITH 1;
ALTER SEQUENCE Menu_MenuID_seq RESTART WITH 1;
ALTER SEQUENCE Playlist_ID_Playlist_seq RESTART WITH 1;
ALTER SEQUENCE Reservasi_ReservasiID_seq RESTART WITH 1;
ALTER SEQUENCE Transaksi_TransaksiID_seq RESTART WITH 1;
ALTER SEQUENCE TransaksiMenu_TransaksiID_seq RESTART WITH 1;
ALTER SEQUENCE Pembayaran_PembayaranID_seq RESTART WITH 1;

INSERT INTO Pelanggan (NamaPelanggan, Alamat, No_Telepon)
SELECT 
    'Pelanggan ' || generate_series,
    'Jl. ' || (ARRAY['Sudirman', 'Thamrin', 'Gatot Subroto', 'HR Rasuna Said', 'Kuningan', 'Mampang', 'Tebet', 'Kemang', 'Cikini', 'Menteng'])[floor(random() * 10 + 1)] || ' No. ' || floor(random() * 200 + 1),
    '08' || lpad(floor(random() * 1000000000)::text, 10, '0')
FROM generate_series(1, 1000);

INSERT INTO Lagu (Judul_Lagu, Nama_Penyanyi, Genre)
SELECT 
    (ARRAY['Cinta', 'Kasih', 'Rindu', 'Bahagia', 'Sedih', 'Mimpi', 'Harapan', 'Kenangan', 'Janji', 'Setia'])[floor(random() * 10 + 1)] || ' ' || 
    (ARRAY['Sejati', 'Abadi', 'Pertama', 'Terakhir', 'Yang Hilang', 'Yang Terindah', 'Di Hati', 'Sepanjang Masa', 'Tanpa Batas', 'Dalam Diam'])[floor(random() * 10 + 1)] || ' ' || generate_series,
    (ARRAY['Raisa', 'Tulus', 'Andmesh', 'Lyodra', 'Tiara Andini', 'Mahalini', 'Rizky Febian', 'Isyana', 'Glenn Fredly', 'Sheila On 7', 'Noah', 'Ungu', 'D''Masiv', 'Armada', 'Seventeen'])[floor(random() * 15 + 1)],
    (ARRAY['Pop', 'Balada', 'Rock', 'Dangdut', 'Jazz', 'R&B', 'Indie', 'Akustik'])[floor(random() * 8 + 1)]
FROM generate_series(1, 1000);

INSERT INTO TabelKaryawan (Nama, Alamat, Jabatan, Shift, username, password)
SELECT 
    (ARRAY['Ahmad', 'Budi', 'Citra', 'Dewi', 'Eko', 'Fitri', 'Gita', 'Hadi', 'Indah', 'Joko', 'Kartika', 'Lukman', 'Maya', 'Nico', 'Olivia'])[floor(random() * 15 + 1)] || ' ' || 
    (ARRAY['Santoso', 'Pratama', 'Wijaya', 'Kusuma', 'Putra', 'Putri', 'Permana', 'Sari', 'Wibowo', 'Anggraini'])[floor(random() * 10 + 1)],
    'Jl. ' || (ARRAY['Pahlawan', 'Veteran', 'Diponegoro', 'Ahmad Yani', 'Basuki Rahmat', 'Pemuda', 'Gajah Mada'])[floor(random() * 7 + 1)] || ' No. ' || floor(random() * 150 + 1),
    (ARRAY['Manager', 'Supervisor', 'Kasir', 'Resepsionis', 'Teknisi Sound', 'Cleaning Service', 'Security'])[floor(random() * 7 + 1)],
    (ARRAY['Pagi', 'Siang', 'Malam'])[floor(random() * 3 + 1)],
    'user' || generate_series,
    'pass' || md5(random()::text)
FROM generate_series(1, 1000);

INSERT INTO Room (NamaRoom, TipeRuangan, TarifPerJam, StatusRuangan)
SELECT 
    'Room ' || (ARRAY['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J'])[floor(random() * 10 + 1)] || '-' || generate_series,
    (ARRAY['Small', 'Medium', 'Large', 'VIP', 'VVIP', 'Keluarga', 'Party Room'])[floor(random() * 7 + 1)],
    (50000 + floor(random() * 450000))::decimal(10,2),
    (ARRAY['Tersedia', 'Terisi', 'Maintenance'])[floor(random() * 3 + 1)]
FROM generate_series(1, 1000);

INSERT INTO Menu (NamaMenu, HargaMenu)
SELECT 
    (ARRAY['Nasi Goreng', 'Mie Goreng', 'Ayam Goreng', 'Sate Ayam', 'Pizza', 'Burger', 'Sandwich', 'Kentang Goreng', 'Onion Ring', 'Chicken Wings'])[floor(random() * 10 + 1)] || ' ' ||
    (ARRAY['Special', 'Deluxe', 'Premium', 'Original', 'Spicy', 'Cheese', 'BBQ', 'Combo', 'Jumbo', 'Mini'])[floor(random() * 10 + 1)],
    (15000 + floor(random() * 85000))::decimal(10,2)
FROM generate_series(1, 1000);

INSERT INTO Playlist (Nama_Playlist, Tanggal_dibuat)
SELECT 
    (ARRAY['Top Hits', 'Lagu Terpopuler', 'Best Of', 'Koleksi', 'Nostalgia', 'Terbaru', 'Favorit', 'Pilihan', 'Hits', 'Chart'])[floor(random() * 10 + 1)] || ' ' ||
    (ARRAY['2024', '2023', '2022', '2021', '2020', '90an', '2000an', 'Indonesia', 'Barat', 'Korea'])[floor(random() * 10 + 1)] || ' #' || generate_series,
    DATE '2020-01-01' + (random() * 1800)::integer
FROM generate_series(1, 1000);

INSERT INTO Playlist_Lagu (ID_Playlist, ID_Lagu)
SELECT 
    floor(random() * 1000 + 1)::integer,
    floor(random() * 1000 + 1)::integer
FROM generate_series(1, 1000)
ON CONFLICT DO NOTHING;

INSERT INTO Playlist_Lagu (ID_Playlist, ID_Lagu)
SELECT 
    floor(random() * 1000 + 1)::integer,
    floor(random() * 1000 + 1)::integer
FROM generate_series(1, 500)
ON CONFLICT DO NOTHING;

INSERT INTO Playlist_Room (ID_Ruangan, ID_Playlist)
SELECT 
    floor(random() * 1000 + 1)::integer,
    floor(random() * 1000 + 1)::integer
FROM generate_series(1, 1000)
ON CONFLICT DO NOTHING;

INSERT INTO Playlist_Room (ID_Ruangan, ID_Playlist)
SELECT 
    floor(random() * 1000 + 1)::integer,
    floor(random() * 1000 + 1)::integer
FROM generate_series(1, 500)
ON CONFLICT DO NOTHING;

CREATE TEMP TABLE temp_reservasi_patterns AS
SELECT 
    row_number() OVER () as pattern_id,
    floor(random() * 1000 + 1)::integer as pelanggan_id,
    floor(random() * 1000 + 1)::integer as karyawan_id,
    (ARRAY['Lunas', 'Belum Lunas', 'Pending'])[floor(random() * 3 + 1)] as status_bayar,
    (ARRAY['Aktif', 'Selesai', 'Dibatalkan'])[floor(random() * 3 + 1)] as status_rsv,
    DATE '2024-01-01' + (random() * 300)::integer as base_date
FROM generate_series(1, 200);

INSERT INTO Reservasi (ID_Pelanggan, ID_Karyawan, Tanggal_Pemesanan, Tanggal_Pemakaian, Status_pembayaran, Status_reservasi)
SELECT 
        CASE WHEN random() < 0.4 THEN 
        (SELECT pelanggan_id FROM temp_reservasi_patterns OFFSET floor(random() * 200) LIMIT 1)
    ELSE 
        floor(random() * 1000 + 1)::integer
    END,
       CASE WHEN random() < 0.3 THEN 
        (SELECT karyawan_id FROM temp_reservasi_patterns OFFSET floor(random() * 200) LIMIT 1)
    ELSE 
        floor(random() * 1000 + 1)::integer
    END,
        DATE '2024-01-01' + (random() * 300)::integer,
 
    CASE WHEN random() < 0.35 THEN 
        (SELECT base_date FROM temp_reservasi_patterns OFFSET floor(random() * 200) LIMIT 1)
    ELSE 
        DATE '2024-01-01' + (random() * 300)::integer + (random() * 7)::integer
    END,
    
    CASE WHEN random() < 0.5 THEN 
        (SELECT status_bayar FROM temp_reservasi_patterns OFFSET floor(random() * 200) LIMIT 1)
    ELSE 
        (ARRAY['Lunas', 'Belum Lunas', 'Pending'])[floor(random() * 3 + 1)]
    END,
    
    CASE WHEN random() < 0.5 THEN 
        (SELECT status_rsv FROM temp_reservasi_patterns OFFSET floor(random() * 200) LIMIT 1)
    ELSE 
        (ARRAY['Aktif', 'Selesai', 'Dibatalkan'])[floor(random() * 3 + 1)]
    END
FROM generate_series(1, 1000);

DROP TABLE temp_reservasi_patterns;


INSERT INTO ReservasiRoom (ReservasiID, RoomID, Tanggal, JamMulai, JamBerakhir, PelangganID)
SELECT 
    r.ReservasiID,
    floor(random() * 1000 + 1)::integer,
    r.Tanggal_Pemakaian,
    TIME '10:00:00' + (floor(random() * 12) || ' hours')::interval,
    TIME '10:00:00' + (floor(random() * 12 + 2) || ' hours')::interval,
    r.ID_Pelanggan
FROM Reservasi r
ORDER BY r.ReservasiID
LIMIT 1000;

INSERT INTO Transaksi (ReservasiID, TanggalTransaksi, PelangganID)
SELECT 
    r.ReservasiID,
    r.Tanggal_Pemakaian,
    r.ID_Pelanggan
FROM Reservasi r
ORDER BY r.ReservasiID
LIMIT 1000;

INSERT INTO TransaksiMenu (MenuID, Jumlah, ReservasiID)
SELECT 
    floor(random() * 1000 + 1)::integer,
    floor(random() * 10 + 1)::integer,
    r.ReservasiID
FROM Reservasi r
ORDER BY r.ReservasiID
LIMIT 1000;

INSERT INTO Pembayaran (ReservasiID, TransaksiID, PelangganID)
SELECT 
    r.ReservasiID,
    t.TransaksiID,
    r.ID_Pelanggan
FROM Reservasi r
JOIN Transaksi t ON t.ReservasiID = r.ReservasiID
ORDER BY r.ReservasiID
LIMIT 1000;

