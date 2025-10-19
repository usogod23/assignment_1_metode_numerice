function [x, err, steps] = perform_iterative (G, c, x0, tol, max_steps)
    % G -> iteration matrix
    % c -> iteration vector
    % x0 -> initial solution
    % tol -> accepted tolerance (norm of the difference between two solutions)
    % max_steps -> the maximum number of iterations

    % x -> final solution
    % err -> last calculated difference (as an euclidean norm)
    % steps -> actual number of steps performed

    % TODO: perform_iterative implementation
    x = x0;
    steps = 0;
    err = 0;

    for i = [1:max_steps]
        x = G * x + c; % calculez urmatoarea iteratie
        steps = steps + 1;
        err = norm(x - x0);

        if err < tol% verific daca eroarea e tolerabila% calculez eroarea
            break% ies din loop daca am gasit o valoare potrivita
        end

        x0 = x; % modific iteratia anterioara
    end

end
