function [decoded_path] = decode_path (path, lines, cols)
    % path -> vector containing the order of the states that arrived
    % 		 to a winning position
    % lines -> numeber of lines
    % cols -> number of columns

    % decoded_path -> vector of pairs (line_index, column_index)
    %                 corresponding to path states
    % hint: decoded_path does not contain indices for the WIN state

    % TODO: decode_path implementation
    decoded_path = zeros(0, 2);
    n = length(path);
    contor = 0;

    for i = 1:n
        j = path(i);

        if j > lines * cols
            % WIN state
            break;
        end

        decoded_path(contor + 1, 1) = floor((j - 1) / cols) + 1;
        decoded_path(contor + 1, 2) = mod(j - 1, cols) + 1;
        contor = contor + 1;
    end

    % display(decoded_path);

end
