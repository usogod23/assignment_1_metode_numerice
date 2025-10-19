function [Adj] = get_adjacency_matrix (Labyrinth)
    % Labyrinth -> the matrix of all encodings

    % Adj -> the adjacency matrix associated to the given labyrinth

    % TODO: get_adjacency_matrix implementation
    Labirint = Labyrinth;
    [m, n] = size(Labirint);
    total_stari = m * n + 2; % +2 pentru stările CASTIG si PIERDERE
    MatriceAdiacenta = sparse(total_stari, total_stari);
    stare_castig = total_stari - 1; % WIN este penultima stare
    stare_pierdere = total_stari; % LOSE este ultima stare

    % Iterăm prin fiecare celulă din labirint
    for i = 1:m

        for j = 1:n
            celula_curenta = (i - 1) * n + j; % Convertim (i,j) într-un index

            % Verificăm mișcarea spre Vest (stânga)
            if bitand(Labirint(i, j), 1) == 0% Dacă nu există perete la vest

                if j > 1
                    % Ne deplasăm spre stânga
                    MatriceAdiacenta(celula_curenta, celula_curenta - 1) = 1;
                else
                    % Ieșim spre stânga către LOSE
                    MatriceAdiacenta(celula_curenta, stare_pierdere) = 1;
                end

            end

            % Verificăm mișcarea spre Est (dreapta)
            if bitand(Labirint(i, j), 2) == 0% Dacă nu există perete la est

                if j < n
                    % Ne deplasăm spre dreapta
                    MatriceAdiacenta(celula_curenta, celula_curenta + 1) = 1;
                else
                    % Ieșim spre dreapta către LOSE
                    MatriceAdiacenta(celula_curenta, stare_pierdere) = 1;
                end

            end

            % Verificăm mișcarea spre Sud (jos)
            if bitand(Labirint(i, j), 4) == 0% Dacă nu există perete la sud

                if i < m
                    % Ne deplasăm în jos
                    MatriceAdiacenta(celula_curenta, celula_curenta + n) = 1;
                else
                    % Ieșim spre sud către WIN
                    MatriceAdiacenta(celula_curenta, stare_castig) = 1;
                end

            end

            % Verificăm mișcarea spre Nord (sus)
            if bitand(Labirint(i, j), 8) == 0% Dacă nu există perete la nord

                if i > 1
                    % Ne deplasăm în sus
                    MatriceAdiacenta(celula_curenta, celula_curenta - n) = 1;
                else
                    % Ieșim spre nord către WIN
                    MatriceAdiacenta(celula_curenta, stare_castig) = 1;
                end

            end

        end

    end

    % Setam conexiunile pentru stările WIN și LOSE
    MatriceAdiacenta(stare_castig, stare_castig) = 1;
    MatriceAdiacenta(stare_pierdere, stare_pierdere) = 1;
    Adj = MatriceAdiacenta;
end
