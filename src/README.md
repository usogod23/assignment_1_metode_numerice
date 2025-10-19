
***README***

TASK 1 – MARKOV IS COMING

*funcția parse_labyrinth:*

* Deschidem fișierul şi citim de pe prima linie dimensiunile matricei, pe care le stocăm.
* Apoi, citim linie cu linie şi introducem fiecare rând în matrice.

*funcția get_adjacency_matrix:*

* Iterăm prin celulele labirintului şi, folosind operaţia bit‑wise AND, stabilim unde există legături între noduri.
* Marcăm aceste legături cu 1 în matricea de adiacenţă.

*funcția get_link_matrix:*

* Apelăm get_adjacency_matrix pentru a obţine matricea de adiacenţă.
* Pentru fiecare rând, numărăm elementele egale cu 1 şi apoi împărţim fiecare element al rândului la numărul de legături găsite.

*funcția get_Jacobi_parameters:*

* Separăm matricea de legături în submatricele G şi c conform cerinţei, pentru a le folosi în algoritmul Jacobi.

*funcția perform_iterative:*

* Aplicăm algoritmul Jacobi pentru a rezolva sistemul liniar şi a obţine soluţia.

*funcția heuristic_greedy:*

* Conform pseudocodului din documentaţie, iterăm până ajungem în starea „win”.
* Din poziţia curentă, găsim vecinii celulei şi alegem pe rând pe cel cu cea mai mare probabilitate de câştig, adăugându‑l în vectorul soluţie.

*funcția decode_path:*

* Având formula de indexare liniară într‑un labirint, determinăm coordonatele fiecărui element din vectorul soluţie:

  * Linia: `row = floor((j – 1)/cols) + 1`
  * Coloana: `col = mod((j – 1), cols) + 1`
* Aceasta ne permite navigarea într‑o matrice bidimensională folosind un index liniar.

---

TASK 2 – LINEAR REGRESSION

*funcția parse_data_set_file:*

* Deschidem fişierul şi spargem în cuvinte prima linie pentru a determina dimensiunile matricei.
* Într‑un loop, citim fiecare linie, o spargem în cuvinte şi, dacă un element este numeric, îl convertim la număr; altfel îl păstrăm ca text.

*funcția prepare_for_regression:*

* Iterăm prin toată matricea şi:

  * Dacă valoarea este numerică, o păstrăm.
  * Dacă este `yes`, punem 1; dacă este `no`, punem 0.
  * Pentru celelalte stringuri, aplicăm transformările specificate în documentaţie.

*funcția linear_regression_function:*

* Folosind vectorizări, aplicăm formula matricială pentru regresie liniară prezentată în temă.

*funcția parse_csv_file:*

* Deschidem fişierul şi, cu ajutorul unui contor de linii, parcurgem fiecare linie până la final.
* Spargem fiecare linie la virgule şi aplicăm aceeaşi logică ca în `parse_data_set_file`.

*funcția gradient_descent:*

* Aplicăm formula de gradient descent din documentaţie.
* La final, setam primul element al vectorului θ să fie 0.

*funcția normal_equation:*

* Verificăm dacă matricea A este pozitiv‑definita
* Urmăm pseudocodul din documentaţie.
* La final, setăm din nou primul element din θ la 0.

*funcțiile ridge_regression și lasso_regression:*

* Aplicăm formulele din document, folosind vectorizări pentru eficientizare.

---

TASK 3 – MNIST

*funcția load_dataset:*

* Folosind `load`, extragem matricele necesare rezolvării.

funcția split_dataset:*

* Permutăm aleator matricele extrase, apoi calculăm procentul pentru seturile de antrenare şi test.
* Umplem noile matrici folosind loop‑uri.

*funcția initialize_weights:*

* Implementăm formula prezentată în temă.

*funcția cost:*

* Remodelăm θ1 şi θ2 cu `reshape`, apoi calculăm activările cu forward propagation conform temei.
* Pentru vectorul de etichete y, aplicăm trasnformarea in matrice binara (sursă: https://www.geeksforgeeks.org/ml-one-hot-encoding/).
* Apoi, folosind vectorizări, calculăm  J.
* Implementăm backpropagation pentru a obţine Theta1_grad şi Theta2_grad, apoi concatenăm într‑un vector-coloană `grad`.

*funcția predict_classes:*

* Remodelăm din nou θ1 şi θ2, aplicăm forward propagation şi apoi, pentru fiecare rând, găsim valoarea maximă şi indexul acesteia (clasa prezisă).

