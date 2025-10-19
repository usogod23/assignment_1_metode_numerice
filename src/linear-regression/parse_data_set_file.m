function [Y, InitialMatrix] = parse_data_set_file(file_path)
    % path -> a relative path to the .txt file

    % Y -> the vector with all actual values
    % InitialMatrix -> the matrix that must be transformed

    % TODO: parse_data_set_file implementation
    % Deschide fisierul pentru citire
    fisier = fopen(file_path, 'r');

    % Citeste prima linie pentru a obtine m si n
    first_line = fgetl(fisier);
    tokens = strsplit(first_line);
    m = str2double(tokens{1}); % Numarul de linii
    n = str2double(tokens{2}); % Numarul de coloane

    % Initializeaza Y ca un vector numeric si InitialMatrix ca un array de celule
    Y = zeros(m, 1);
    InitialMatrix = cell(m, n);

    % Parcurge fiecare linie din fisier
    for i = 1:m
        current_line = fgetl(fisier); % Citeste linia curenta
        tokens = strsplit(current_line); % Imparte linia in token-uri
        Y(i) = str2double(tokens{1}); % Prima coloana este adaugata in Y

        % Parcurge fiecare coloana
        for j = 1:n
            token = tokens{j + 1}; % Sari peste prima coloana

            if isnan(str2double(token))
                % Daca token-ul nu este numeric, il pastreaza ca string
                InitialMatrix{i, j} = token;
            else
                % Daca token-ul este numeric, il converteste la numar
                InitialMatrix{i, j} = str2double(token);
            end

        end

    end
