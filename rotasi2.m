function [G] = rotasi2(F, sudut)
    % Ambil ukuran gambar
    C = size(F); % size(F) mengembalikan [tinggi, lebar]
    tinggi = C(1); % Baris (tinggi)
    lebar = C(2);  % Kolom (lebar)

    % Konversi sudut ke radian
    rad = pi * sudut / 180;
    cosa = cos(rad);
    sina = sin(rad);

    % Inisialisasi matriks keluaran G
    G = zeros(tinggi, lebar, 'uint8'); % Sesuaikan tipe data dengan F

    % Looping untuk transformasi rotasi
    for y = 1:tinggi
        for x = 1:lebar
            x2 = round(x * cosa + y * sina);
            y2 = round(y * cosa - x * sina);

            if (y2 >= 1) && (y2 <= tinggi) && (x2 >= 1) && (x2 <= lebar)
                G(y, x) = F(y2, x2);
            else
                G(y, x) = 0;
            end
        end
    end
end
