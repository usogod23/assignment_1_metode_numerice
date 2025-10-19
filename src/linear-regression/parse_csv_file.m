function [Y, InitialMatrix] = parse_csv_file(file_path)
    % path -> a relative path to the .csv file

    % Y -> the vector with all actual values
    % InitialMatrix -> the matrix that must be transformed

    % TODO: parse_csv_file implementation
    fisier = fopen(file_path, "r");

    % Citim și ignorăm header-ul (prima linie)
    fgetl(fisier);

    Y = zeros(0, 1); % Vector coloană pentru Y
    InitialMatrix = cell(0, 0);

    contor_linii = 0;

    while ~feof(fisier)
        current_line = fgetl(fisier);
        contor_linii = contor_linii + 1;

        % Împărțim după virgula
        tokens = strsplit(current_line, ',');

        % Procesăm Y (prima coloană)
        Y(contor_linii, 1) = str2double(tokens{1});

        for j = 2:length(tokens)
            token = tokens{j};

            if isnan(str2double(token))
                InitialMatrix{contor_linii, j - 1} = token;
            else
                InitialMatrix{contor_linii, j - 1} = str2double(token);
            end

        end

    end

    fclose(fisier);
end
