SELECT pl.namapelanggan, SUM(p.pembayaranid) AS total_belanja
FROM pelanggan pl
JOIN reservasi r ON pl.pelangganid = r.id_pelanggan
JOIN transaksi t ON r.reservasiid = t.reservasiid
JOIN pembayaran p ON t.transaksiid = p.transaksiid
GROUP BY pl.pelangganid, pl.namapelanggan
ORDER BY total_belanja DESC
LIMIT 10;
