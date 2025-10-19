function [path] = heuristic_greedy (start_position, probabilities, Adj)
    % start_position -> the starting point in the labyrinth
    % probabilities -> vector of associated probabilities: including WIN and LOSE
    % Adj -> adjacency matrix

    % path -> the states chosen by the algorithm

    % TODO: heuristic_greedy implementation
    path = [start_position];
    n = size(Adj, 1);
    pozitie_win = n - 1; % Starea WIN
    pozitie_lose = n; % Starea LOSE
    visited = false(1, n); % Urmărește stările vizitate
    visited(start_position) = true;

    while isempty(path) == 0
        % Obține poziția curentă (ultimul element din path)
        pozitie_curenta = path(end);

        % Verifică dacă poziția curentă este starea WIN
        if pozitie_curenta == pozitie_win
            return;
        end

        % Găsește vecinii nevizitati ai poziției curente
        vecini = [];

        for i = 1:n

            if Adj(pozitie_curenta, i) && visited(i) == 0
                vecini = [vecini, i];
            end

        end

        if isempty(vecini)
            % Dacă nu există vecini nevizitati, revino la pasul anterior
            path(end) = [];
        else
            % Selectează vecinul nevizitat cu cea mai mare probabilitatea de WIN
            max_prob = -inf;
            next_position = -1;

            for i = 1:length(vecini)

                if probabilities(vecini(i)) > max_prob
                    max_prob = probabilities(vecini(i));
                    next_position = vecini(i);
                end

            end

            % Marchează vecinul ca vizitat și adaugă-l în path
            visited(next_position) = true;
            path = [path, next_position];
        end

    end

end
