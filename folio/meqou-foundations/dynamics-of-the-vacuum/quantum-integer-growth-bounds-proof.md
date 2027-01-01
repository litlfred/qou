Write $e_k = n - 1 - 2k$ for the exponent of the $k$-th term, so $[n]_q = \sum_{k=0}^{n-1} q^{e_k}$. Every term is positive because $q > 0$. The form of $[n]_q$ in Definition \ref{def:q-step}, $\sum_{i=0}^{n-1} q^{i} q^{-(n-1-i)}$, is the same sum with $i = n - 1 - k$.

*Part 1* pairs each term with its mirror image. The reflection $k \mapsto n - 1 - k$ permutes $\{0, \ldots, n-1\}$ and sends $e_k$ to $e_{n-1-k} = -e_k$, so the same sum can be written $[n]_q = \sum_k q^{-e_k}$. Adding the two expressions,
$$
  2\,[n]_q = \sum_{k=0}^{n-1} \bigl( q^{e_k} + q^{-e_k} \bigr).
$$
For every unit $x > 0$ one has $x + x^{-1} \ge 2$, because $x + x^{-1} - 2 = (x - 1)^2 / x$ is a square times the positive element $x^{-1}$. Applied to $x = q^{e_k}$, each of the $n$ brackets is at least $2$, so $2[n]_q \ge 2n$. The point is that the symmetric $q$-integer is a sum of reciprocal pairs, and a positive unit and its reciprocal always average to at least $1$.

*Part 2* bounds every term by the largest one. For $q \ge 1$ the map $e \mapsto q^{e}$ is non-decreasing on the integers, and $e_k \le n - 1$ for every $k \ge 0$. Hence each of the $n$ terms is at most $q^{\,n-1}$, and the sum is at most $n\, q^{\,n-1}$.

*Part 3* keeps only the largest term. For $n \ge 1$ the index $k = 0$ occurs, with exponent $e_0 = n - 1$, and every other term is positive, so $[n]_q \ge q^{\,n-1}$.

*Part 4* passes these bounds through squaring, which preserves inequalities between non-negative elements. By part 1, $0 \le m \le [m]_q$, so $m^2 \le [m]_q^2$ for each $m = 1, \ldots, n$, and summing gives the first bound. For the second, all summands of $V(n)$ are squares and hence non-negative, so $V(n)$ is at least its last summand $[n]_q^2$. By part 3, $0 < q^{\,n-1} \le [n]_q$, so $[n]_q^2 \ge (q^{\,n-1})^2 = q^{\,2(n-1)}$.
