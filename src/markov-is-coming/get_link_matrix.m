function [Link] = get_link_matrix (Labyrinth)
    % Labyrinth -> the matrix of all encodings

    % Link -> the link matrix associated to the given labyrinth

    % TODO: get_link_matrix implementation
    MatriceAdiacenta = get_adjacency_matrix(Labyrinth);
    [m, n] = size(Labyrinth);
    total_stari = m * n + 2; % +2 pentru stările CASTIG si PIERDERE

    for i = 1:total_stari
        counter = 0;

        for j = 1:total_stari
            %Calculam numarul de legaturi pentru fiecare stare
            if MatriceAdiacenta(i, j) == 1
                counter = counter + 1;
            end

        end

        %Impartim intreaga linie la numarul de legaturi
        MatriceAdiacenta(i, :) = MatriceAdiacenta(i, :) ./ counter;
    end

    Link = MatriceAdiacenta;
end
