function g = perbesar(berkas, sy, sx)
    % PERBESAR Melakukan operasi pembesaran citra.
    % Masukan:
    %   berkas : nama berkas image
    %   sy     : skala pembesaran pada sumbu Y
    %   sx     : skala pembesaran pada sumbu X
    % Versi 1

    % Membaca gambar dan mengambil ukuran asli
    f = berkas;
    [tinggi, lebar] = size(f);

    % Menghitung ukuran baru setelah pembesaran
    tinggi_baru = round(tinggi * sy);
    lebar_baru = round(lebar * sx);

    % Mengonversi gambar ke tipe double untuk perhitungan
    f2 = double(f);
    g = zeros(tinggi_baru, lebar_baru);

    % Proses pembesaran
    for y = 1:tinggi_baru
        y2 = ((y - 1) / sy) + 1;
        for x = 1:lebar_baru
            x2 = ((x - 1) / sx) + 1;
            g(y, x) = f2(floor(y2), floor(x2));
        end
    end

    % Mengonversi kembali ke uint8
    g = uint8(g);
end
