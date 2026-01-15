function histo(img)
    % HISTO Digunakan sebagai contoh pembuatan histogram
    [jum_baris, jum_kolom] = size(img);
    img = double(img);
    Histog = zeros(256, 1);

    for baris = 1 : jum_baris
        for kolom = 1 : jum_kolom
            Histog(img(baris, kolom) + 1) = Histog(img(baris, kolom) + 1) + 1;
        end
    end

    % Tampilkan dalam bentuk diagram batang
    Horis = (0:255)';
    bar(Horis,Histog);
