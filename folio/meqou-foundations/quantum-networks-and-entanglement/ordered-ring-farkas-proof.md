*Part 1* is proved by induction on $n$, following Bartl \cite{bartl2012}. The idea is that a constraint which is not needed can be dropped, and a constraint which is needed can be removed by projecting onto its hyperplane.

For $n = 0$ the hypothesis says $b \cdot x \ge 0$ for every $x$. Taking $x = -b$ gives $-\sum_k b_k^2 \ge 0$. In an ordered ring a sum of squares is $0$ only when each square is, and $b_k^2 = 0$ forces $b_k = 0$ because an ordered ring has no zero divisors. So $b = 0$, and $c = 1$ with the empty combination works.

For the step from $n$ to $n + 1$, there are two cases. If the first $n$ constraints already imply $b \cdot x \ge 0$, the induction hypothesis gives $c > 0$ and $u_1, \ldots, u_n \ge 0$ with $c\,b = \sum_{i \le n} u_i a_i$, and $u_{n+1} = 0$ finishes. Otherwise some $x_0$ has $a_i \cdot x_0 \ge 0$ for $i \le n$ and $b \cdot x_0 < 0$. Then $\alpha := a_{n+1} \cdot x_0 < 0$: if it were $\ge 0$, the hypothesis would give $b \cdot x_0 \ge 0$.

Project along $x_0$. For $x \in R^\iota$ put $y = -\alpha\, x + (a_{n+1} \cdot x)\, x_0$. Then $a_{n+1} \cdot y = -\alpha\,(a_{n+1} \cdot x) + (a_{n+1} \cdot x)\,\alpha = 0$, so $y$ lies on the hyperplane of the last constraint, and for every vector $v$
$$
  v \cdot y = v' \cdot x, \qquad v' := -\alpha\, v + (v \cdot x_0)\, a_{n+1} .
$$
Now suppose $a_i' \cdot x \ge 0$ for $i \le n$. Then $a_i \cdot y \ge 0$ for $i \le n$ and $a_{n+1} \cdot y = 0$, so the hypothesis gives $b \cdot y \ge 0$, that is $b' \cdot x \ge 0$. The $n$ vectors $a_i'$ and the vector $b'$ therefore satisfy the hypothesis of the lemma, and induction gives $c > 0$ and $u_i \ge 0$ with $c\, b' = \sum_{i \le n} u_i\, a_i'$. Expanding the primes and moving the multiples of $a_{n+1}$ to one side,
$$
  c\,(-\alpha)\; b = \sum_{i \le n} u_i\,(-\alpha)\; a_i + \Bigl( \sum_{i \le n} u_i\,(a_i \cdot x_0) - c\,(b \cdot x_0) \Bigr)\, a_{n+1} .
$$
Here $c\,(-\alpha) > 0$, each $u_i(-\alpha) \ge 0$, and the last coefficient is $\ge 0$ because $u_i \ge 0$, $a_i \cdot x_0 \ge 0$ and $b \cdot x_0 < 0$. This is the required certificate for $n + 1$ constraints. A family indexed by a finite set $\kappa$ is reduced to this case by numbering $\kappa$.

*Part 2.* Fix $j_0 \in J$. First find $x$ with $p_{j_0} \cdot x > 0$, $p_j \cdot x \ge 0$ for all $j$ and $h_v \cdot x = 0$ for all $v$. If there were none, every $x$ with $p_j \cdot x \ge 0$, $h_v \cdot x \ge 0$ and $-h_v \cdot x \ge 0$ would have $-p_{j_0} \cdot x \ge 0$. Part 1, applied to the family $(p_j)$, $(h_v)$, $(-h_v)$ and the vector $-p_{j_0}$, gives $c > 0$ and non-negative coefficients with
$$
  -c\, p_{j_0} = \sum_j u_j\, p_j + \sum_v (u_v^+ - u_v^-)\, h_v ,
$$
that is $\sum_j u_j'\, p_j = \sum_v (u_v^- - u_v^+)\, h_v$ with $u_j' = u_j$ for $j \ne j_0$ and $u_{j_0}' = u_{j_0} + c > 0$. All $u_j' \ge 0$ and one is nonzero, against the hypothesis. So such an $x_{j_0}$ exists for each $j_0$. Their sum $x = \sum_{j_0} x_{j_0}$ has $h_v \cdot x = 0$, and $p_j \cdot x \ge p_j \cdot x_j > 0$ for every $j$, since the other summands contribute non-negative amounts.
