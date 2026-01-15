function [G] = rotasi(F, sudut)
    [tinggi, lebar] = size(F);
    G = zeros(size(F));
    G = uint8(G);

    rad = pi * sudut / 180;
    cosa = cos(rad);
    sina = sin(rad);

    for y = 1:tinggi
        for x = 1:lebar
            x2 = round(x * cosa + y * sina);
            y2 = round(y * cosa - x * sina);

            if (y2 >= 1) && (y2 <= tinggi) && ...
               (x2 >= 1) && (x2 <= lebar)
                G(y2, x2) = F(y, x);
            end
        end
    end
end
