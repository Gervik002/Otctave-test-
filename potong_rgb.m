function [Hasil] = potong_rgb(Img, f1, f2)
    % Pastikan gambar dalam format uint8
    Img = uint8(Img);

    [tinggi, lebar, kanal] = size(Img);
    Hasil = Img;

    for k = 1 : kanal  % Untuk tiap channel: R, G, B
        for baris = 1 : tinggi
            for kolom = 1 : lebar
                if Hasil(baris, kolom, k) <= f1
                    Hasil(baris, kolom, k) = 0;
                elseif Hasil(baris, kolom, k) >= f2
                    Hasil(baris, kolom, k) = -255;
                end
            end
        end
    end
end
