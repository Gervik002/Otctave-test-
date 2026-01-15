function [G] = translasi(F, gy, gx)
    [tinggi, lebar] = size(F);
    G = zeros(size(F), 'uint8');

    for y = 1:tinggi
        for x = 1:lebar
            if (y + gy >= 1) && (y + gy <= tinggi) && ...
               (x + gx >= 1) && (x + gx <= lebar)
                G(y + gy, x + gx) = F(y, x);
            end
        end
    end
endfunction

