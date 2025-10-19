function [X_train, y_train, X_test, y_test] = split_dataset(X, y, percent)
    % X -> the loaded dataset with all training examples
    % y -> the corresponding labels
    % percent -> fraction of training examples to be put in training dataset

    % X_[train|test] -> the datasets for training and test respectively
    % y_[train|test] -> the corresponding labels

    % Example: [X, y] has 1000 training examples with labels and percent = 0.85
    %           -> X_train will have 850 examples
    %           -> X_test will have the other 150 examples

    % TODO: split_dataset implementation

    m = size(X, 1);
    n = size(X, 2);

    % Generează o permutare aleatoare a indicilor
    shuffled_indices = randperm(m);

    % Amestecă datele și etichetele în același mod
    X_shuffled = X(shuffled_indices, :);
    y_shuffled = y(shuffled_indices, :);

    % Calculează indicele de împărțire
    split_idx = round(percent * m);

    % Inițializează matricile de ieșire
    X_train = zeros(split_idx, n);
    y_train = zeros(split_idx, 1);
    X_test = zeros(m - split_idx, n);
    y_test = zeros(m - split_idx, 1);

    % Copiază valorile în X_train și y_train
    for i = 1:split_idx
        X_train(i, :) = X_shuffled(i, :);
        y_train(i) = y_shuffled(i);
    end

    % Copiază valorile în X_test și y_test
    for i = split_idx + 1:m
        X_test(i - split_idx, :) = X_shuffled(i, :);
        y_test(i - split_idx) = y_shuffled(i);
    end

end
