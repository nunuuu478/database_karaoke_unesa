CREATE TABLE Pelanggan (
    PelangganID SERIAL PRIMARY KEY,
    NamaPelanggan VARCHAR(100) NOT NULL,
    Alamat TEXT,
    No_Telepon VARCHAR(20)
);


CREATE TABLE Lagu (
    ID_Lagu SERIAL PRIMARY KEY,
    Judul_Lagu VARCHAR(200) NOT NULL,
    Nama_Penyanyi VARCHAR(100),
    Genre VARCHAR(50)
);


CREATE TABLE TabelKaryawan (
    ID_Karyawan SERIAL PRIMARY KEY,
    Nama VARCHAR(100) NOT NULL,
    Alamat TEXT,
    Jabatan VARCHAR(50),
    Shift VARCHAR(20),
    username VARCHAR(50) UNIQUE,
    password VARCHAR(255)
);


CREATE TABLE Room (
    RoomID SERIAL PRIMARY KEY,
    NamaRoom VARCHAR(100) NOT NULL,
    TipeRuangan VARCHAR(50),
    TarifPerJam DECIMAL(10, 2),
    StatusRuangan VARCHAR(20) CHECK (StatusRuangan IN ('Tersedia', 'Terisi', 'Maintenance'))
);


CREATE TABLE Pembayaran (
    PembayaranID SERIAL PRIMARY KEY,
    ReservasiID INTEGER,
    TransaksiID INTEGER,
    PelangganID INTEGER
);


CREATE TABLE Menu (
    MenuID SERIAL PRIMARY KEY,
    NamaMenu VARCHAR(100) NOT NULL,
    HargaMenu DECIMAL(10, 2)
);


CREATE TABLE Playlist (
    ID_Playlist SERIAL PRIMARY KEY,
    Nama_Playlist VARCHAR(100) NOT NULL,
    Tanggal_dibuat DATE
);


CREATE TABLE Playlist_Lagu (
    ID_Playlist INTEGER,
    ID_Lagu INTEGER,
    PRIMARY KEY (ID_Playlist, ID_Lagu),
    FOREIGN KEY (ID_Playlist) REFERENCES Playlist(ID_Playlist) ON DELETE CASCADE,
    FOREIGN KEY (ID_Lagu) REFERENCES Lagu(ID_Lagu) ON DELETE CASCADE
);


CREATE TABLE Playlist_Room (
    ID_Ruangan INTEGER,
    ID_Playlist INTEGER,
    PRIMARY KEY (ID_Ruangan, ID_Playlist),
    FOREIGN KEY (ID_Ruangan) REFERENCES Room(RoomID) ON DELETE CASCADE,
    FOREIGN KEY (ID_Playlist) REFERENCES Playlist(ID_Playlist) ON DELETE CASCADE
);


CREATE TABLE Reservasi (
    ReservasiID SERIAL PRIMARY KEY,
    ID_Pelanggan INTEGER,
    ID_Karyawan INTEGER,
    Tanggal_Pemesanan DATE NOT NULL,
    Tanggal_Pemakaian DATE NOT NULL,
    Status_pembayaran VARCHAR(20) CHECK (Status_pembayaran IN ('Lunas', 'Belum Lunas', 'Pending')),
    Status_reservasi VARCHAR(20) CHECK (Status_reservasi IN ('Aktif', 'Selesai', 'Dibatalkan')),
    FOREIGN KEY (ID_Pelanggan) REFERENCES Pelanggan(PelangganID),
    FOREIGN KEY (ID_Karyawan) REFERENCES TabelKaryawan(ID_Karyawan)
);


CREATE TABLE ReservasiRoom (
    ReservasiID INTEGER,
    RoomID INTEGER,
    Tanggal DATE NOT NULL,
    JamMulai TIME NOT NULL,
    JamBerakhir TIME NOT NULL,
    PelangganID INTEGER,
    PRIMARY KEY (ReservasiID, RoomID),
    FOREIGN KEY (ReservasiID) REFERENCES Reservasi(ReservasiID) ON DELETE CASCADE,
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID),
    FOREIGN KEY (PelangganID) REFERENCES Pelanggan(PelangganID)
);


CREATE TABLE TransaksiMenu (
    TransaksiID SERIAL PRIMARY KEY,
    MenuID INTEGER,
    Jumlah INTEGER NOT NULL,
    ReservasiID INTEGER,
    FOREIGN KEY (MenuID) REFERENCES Menu(MenuID),
    FOREIGN KEY (ReservasiID) REFERENCES Reservasi(ReservasiID)
);


CREATE TABLE Transaksi (
    TransaksiID SERIAL PRIMARY KEY,
    ReservasiID INTEGER,
    TanggalTransaksi DATE NOT NULL,
    PelangganID INTEGER,
    FOREIGN KEY (ReservasiID) REFERENCES Reservasi(ReservasiID),
    FOREIGN KEY (PelangganID) REFERENCES Pelanggan(PelangganID)
);


ALTER TABLE Pembayaran
    ADD FOREIGN KEY (PelangganID) REFERENCES Pelanggan(PelangganID),
    ADD FOREIGN KEY (ReservasiID) REFERENCES Reservasi(ReservasiID),
    ADD FOREIGN KEY (TransaksiID) REFERENCES Transaksi(TransaksiID);


CREATE INDEX idx_reservasi_pelanggan ON Reservasi(ID_Pelanggan);
CREATE INDEX idx_reservasi_karyawan ON Reservasi(ID_Karyawan);
CREATE INDEX idx_reservasiroom_room ON ReservasiRoom(RoomID);
CREATE INDEX idx_transaksi_reservasi ON Transaksi(ReservasiID);
CREATE INDEX idx_playlist_lagu_playlist ON Playlist_Lagu(ID_Playlist);
CREATE INDEX idx_playlist_lagu_lagu ON Playlist_Lagu(ID_Lagu);