function [Labyrinth] = parse_labyrinth(file_path)
    % file_path -> the relative path to a file that needs to
    %              be loaded_graphics_toolkits

    % Labyrinth -> the matrix of all encodings for the labyrinth's walls

    % TODO: parse_labyrinth implementation
    % Deschide fișierul pentru citire
    fisier = fopen(file_path, "r");

    % Citește prima linie pentru a obține dimensiunile labirintului
    first_line = fgetl(fisier);
    dims = sscanf(first_line, "%d %d");
    n = dims(1); % Numărul de rânduri
    m = dims(2); % Numărul de coloane

    % Inițializează matricea labirintului cu zerouri
    Labyrinth = zeros(n, m);

    % Citește fiecare linie următoare pentru a popula matricea labirintului
    for i = 1:n
        line = fgetl(fisier);
        Labyrinth(i, :) = sscanf(line, "%d");
    end

    % Închide fișierul
    fclose(fisier);

end
