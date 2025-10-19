function [J, grad] = cost_function(params, X, y, lambda, input_layer_size, hidden_layer_size, output_layer_size)
    % Reshape params în Theta1 și Theta2
    % Calculăm câți parametri are Theta1
    num_param_Theta1 = hidden_layer_size * (input_layer_size + 1);
    % Extragem valorile pentru Theta1 din vectorul 'params'
    Theta1 = reshape(params(1:num_param_Theta1), hidden_layer_size, input_layer_size + 1);
    % Extragem restul valorilor pentru Theta2
    Theta2 = reshape(params(num_param_Theta1 + 1:end), output_layer_size, hidden_layer_size + 1);
    m = size(X, 1); % Numărul de exemple de antrenament

    coloana_de_1 = ones(m, 1); % Coloana de 1 pentru bias
    % Forward propagation
    a1 = [coloana_de_1, X]; % Adaugă bias (coloana de 1)
    z2 = a1 * Theta1';
    a2 = sigmoid(z2);
    a2 = [coloana_de_1, a2]; % Adaugă bias
    z3 = a2 * Theta2';
    a3 = sigmoid(z3);

    % Convertire y în matrice binară
    y_matrix = zeros(m, output_layer_size);

    for i = 1:m
        y_matrix(i, y(i)) = 1;
    end

    J_unregularized = (1 / m) * sum(sum(-y_matrix .* log(a3) - (1 - y_matrix) .* log(1 - a3)));

    % Regularizare (exact ca în document)
    reg_term = (lambda / (2 * m)) * (sum(sum(Theta1(:, 2:end).^2)) + sum(sum(Theta2(:, 2:end).^2)));
    J = J_unregularized + reg_term;

    % Backpropagation
    delta3 = a3 - y_matrix;
    sigmoid_derivat = sigmoid(z2) .* (1 - sigmoid(z2));
    delta2 = (delta3 * Theta2(:, 2:end)) .* sigmoid_derivat;

    % Calcul gradienti
    Delta1 = delta2' * a1;
    Delta2 = delta3' * a2;

    Theta1_grad = (1 / m) * Delta1;
    Theta2_grad = (1 / m) * Delta2;

    Theta1_grad(:, 2:end) = Theta1_grad(:, 2:end) + (lambda / m) * Theta1(:, 2:end);

    Theta2_grad(:, 2:end) = Theta2_grad(:, 2:end) + (lambda / m) * Theta2(:, 2:end);

    % Unroll gradientii într-un vector folosind un loop
    grad = zeros(numel(Theta1_grad) + numel(Theta2_grad), 1); % Declara vector coloană
    contor = 1;

    for i = 1:numel(Theta1_grad)
        grad(contor) = Theta1_grad(i);
        contor = contor + 1;
    end

    for i = 1:numel(Theta2_grad)
        grad(contor) = Theta2_grad(i);
        contor = contor + 1;
    end

end
