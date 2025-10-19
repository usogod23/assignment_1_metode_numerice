function [classes] = predict_classes(X, weights, input_layer_size, hidden_layer_size, output_layer_size)
    % Reformează vectorul de greutăți în matricile Theta1 și Theta2
    % Calculăm câte elemente are Theta1
    nr_elem_Theta1 = hidden_layer_size * (input_layer_size + 1);

    % Extragem primele valori din weights și le punem în Theta1 (matrice)
    Theta1 = reshape(weights(1:nr_elem_Theta1), ...
        hidden_layer_size, input_layer_size + 1);

    % Începem de la următorul index și extragem restul pentru Theta2
    Theta2 = reshape(weights(nr_elem_Theta1 + 1:end), ...
        output_layer_size, hidden_layer_size + 1);

    % Propagare înainte
    m = size(X, 1); % Numărul de exemple de antrenament

    coloana_de_1 = ones(m, 1); % Coloana de 1 pentru bias
    % Forward propagation
    a1 = [coloana_de_1, X]; % Adaugă bias (coloana de 1)
    z2 = a1 * Theta1';
    a2 = sigmoid(z2);
    a2 = [coloana_de_1, a2]; % Adaugă bias
    z3 = a2 * Theta2';
    a3 = sigmoid(z3);

    % Obține indicii claselor prezise (de la 1 la 10)
    [m, n] = size(a3); % m = numărul de exemple, n = numărul de clase
    max_vals = zeros(m, 1);
    classes = zeros(m, 1);

    for i = 1:m% Parcurgem fiecare exemplu (fiecare rând)
        current_max = -Inf; % Inițializăm maximul cu cea mai mică valoare posibilă
        current_index = 1; % Inițializăm indexul cu 1

        for j = 1:n% Parcurgem fiecare clasă (fiecare coloană)

            if a3(i, j) > current_max
                current_max = a3(i, j); % Actualizăm maximul
                current_index = j; % Actualizăm indexul
            end

        end

        max_vals(i) = current_max; % Salvăm valoarea maximă pentru exemplul i
        classes(i) = current_index; % Salvăm indexul clasei corespunzătoare
    end

    % Ajustează etichetele: convertește 10 în 0
    classes(classes == 10) = 0;
end
