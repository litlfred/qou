**Idea.** In Young's seminormal form the generator $\sigma_1$ acts diagonally on the tableau basis, because the entries $1$ and $2$ of a standard tableau are always adjacent in the corner: $2$ sits either to the right of $1$ or below it. So $\chi_\lambda(\sigma_1)$ is just a count of tableaux of two kinds, weighted by the two Hecke eigenvalues $q$ and $-q^{-1}$. For a self-conjugate shape, transposition matches the two kinds one-for-one, the weights combine into $q - q^{-1} = h$, and the coefficient is half the number of standard tableaux, which the hook-length formula supplies. Products of distinct generators are not diagonal, but their traces still only see the diagonal, so the $[3,1,1]$ values reduce to a sum over its six tableaux.

Throughout, $H_n$ is the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ over a commutative ring in which $q$ is a unit and $1 - q^m$ is a unit for every integer $m \neq 0$ (over a field: $q$ is not a root of unity), and $h = q - q^{-1}$. These units are exactly the denominators of the seminormal form, so every formula below is an identity in the ring.

**Step 1 — the seminormal form.** The seminormal $H_n$-module $S^\lambda$ is free with a basis $\{v_T\}$ indexed by standard Young tableaux $T$ of shape $\lambda$, on which $\sigma_i$ acts by $\sigma_i v_T = a_\rho\, v_T + b_T\, v_{s_i T}$, where $\rho$ is the axial distance (content of the cell of $i+1$ minus content of the cell of $i$), $a_\rho = h/(1 - q^{-2\rho})$, and the second term is absent when $s_i T$ is not standard \cite{hoefsmit1974}; at $q = 1$ it is Young's seminormal form of $S_n$. Two values of $a_\rho$ matter here: if $i, i+1$ are in the same row then $\rho = 1$ and $a_1 = h q^2/(q^2-1) = q$; if they are in the same column then $\rho = -1$ and $a_{-1} = h/(1-q^2) = -q^{-1}$. These are exactly the two roots of the Hecke quadratic, as they must be, since swapping $i$ and $i+1$ is then impossible and $v_T$ is an eigenvector.

**Step 2 — the single-generator character for every $\lambda$.** In any standard tableau, $1$ is at the corner $(0,0)$ and $2$ is at $(0,1)$ or $(1,0)$, the only cells it can occupy. So every $T$ is of exactly one of two kinds, row ($1,2$ in the same row) or column, and $\sigma_1$ is diagonal with entries $q$ and $-q^{-1}$. Writing $r_\lambda$ and $k_\lambda$ for the numbers of the two kinds,
$$
\chi_\lambda(\sigma_1) = r_\lambda q - k_\lambda q^{-1} = \frac{r_\lambda q^2 - k_\lambda}{q^2 - 1}\, h .
$$
The coefficient $c_\lambda = (r_\lambda q^2 - k_\lambda)/(q^2-1)$ is a rational function of $q^2$ with integer coefficients ($q^2 - 1$ is a unit by hypothesis). Clearing the denominator, this is the identity $(q^2-1)\,\chi_\lambda(\sigma_1) = (r_\lambda q^2 - k_\lambda)\,h$, which holds because $q\cdot q^{-1} = 1$. This proves the first claim for every $n$, in particular for $n \leq 7$.

**Step 3 — self-conjugate shapes.** If $\lambda = \lambda'$, transposing a tableau gives a standard tableau of the same shape and exchanges the two kinds; transposing twice is the identity, so this is a bijection and $r_\lambda = k_\lambda$. Then $c_\lambda = r_\lambda (q^2-1)/(q^2-1) = r_\lambda$, an integer, and since $r_\lambda + k_\lambda = f^\lambda$ (the number of standard tableaux), $c_\lambda = f^\lambda/2$. The hook-length formula $f^\lambda = n!/\prod_{x} h(x)$ \cite{sagan2001} gives:

| $\lambda$ | hook lengths | $f^\lambda$ | $c_\lambda$ |
|:--:|:--:|:--:|:--:|
| $[2,1]$ | $3,1,1$ | $6/3 = 2$ | $1$ |
| $[3,1,1]$ | $5,2,1,2,1$ | $120/20 = 6$ | $3$ |
| $[3,2,1]$ | $5,3,1,3,1,1$ | $720/45 = 16$ | $8$ |
| $[4,1,1,1]$ | $7,3,2,1,3,2,1$ | $5040/252 = 20$ | $10$ |

which is the tabulated column.

**Step 4 — traces of products of distinct generators.** The matrix of $\sigma_k$ has, in the column of $T$, the diagonal entry $a_{\rho_k(T)}$ and at most one other entry, in the row of $s_kT$ (the tableau with $k$ and $k+1$ exchanged). The diagonal entry of $\sigma_k\sigma_l$ at $T$ therefore collects a term from every way of going from $T$ back to $T$ by applying "stay or swap at $l$", then "stay or swap at $k$". For $k \ne l$ the only such way is to stay twice: $s_k s_l T \ne T$, because the cell of $T$ holding $l$ holds $l+1$ in $s_lT$, and exchanging $k \ne l$ with $k+1$ cannot turn $l+1$ back into $l$. The same holds for three pairwise distinct generators: looking at the cell that holds the smallest of the three indices, its entry is moved up once and never back down. Hence, for pairwise distinct generators,
$$\chi_\lambda(\sigma_k\sigma_l) = \sum_T a_{\rho_k(T)}\,a_{\rho_l(T)}, \qquad \chi_\lambda(\sigma_k\sigma_l\sigma_m) = \sum_T a_{\rho_k(T)}\,a_{\rho_l(T)}\,a_{\rho_m(T)} .$$

**Step 5 — the $[3,1,1]$ pair and triple characters.** A standard tableau of shape $[3,1,1]$ is fixed by the two entries that join $1$ in the first row, so there are six. The cells have contents $0, 1, 2$ along the first row and $-1, -2$ down the first column, and the axial distances $\rho_k = c(k+1) - c(k)$ are:

| first row | $\rho_1$ | $\rho_2$ | $\rho_3$ | $\rho_4$ |
|:--:|:--:|:--:|:--:|:--:|
| $1,2,3$ | $1$ | $1$ | $-3$ | $-1$ |
| $1,2,4$ | $1$ | $-2$ | $3$ | $-4$ |
| $1,2,5$ | $1$ | $-2$ | $-1$ | $4$ |
| $1,3,4$ | $-1$ | $2$ | $1$ | $-4$ |
| $1,3,5$ | $-1$ | $2$ | $-3$ | $4$ |
| $1,4,5$ | $-1$ | $-1$ | $3$ | $1$ |

Two facts about the weights do the work: $a_1 = q$, $a_{-1} = -q^{-1}$, and $a_\rho + a_{-\rho} = h$. For the far pairs the table pairs $\rho$ with $-\rho$: for instance
$$\chi(\sigma_2\sigma_4) = (a_2 + a_{-2})(a_4 + a_{-4}) + 2\,a_1 a_{-1} = h^2 - 2,$$
and $\chi(\sigma_1\sigma_3) = (q - q^{-1})(a_3 + a_{-3}) - 2 = h^2 - 2$, likewise for $(1,4)$. The adjacent pairs and the triples need the values themselves, $a_\rho = h/(1 - q^{-2\rho})$; for example $a_2 = q^3/(q^2+1)$ and $a_{-2} = -q^{-1}/(q^2+1)$ give
$$\chi(\sigma_1\sigma_2) = q^2 + q^{-2} + 2q\,a_{-2} - 2q^{-1}a_2 = q^2 + q^{-2} - 2 = h^2 .$$
The remaining five values ($\chi(\sigma_2\sigma_3)$, $\chi(\sigma_3\sigma_4)$, and the two triples) are identities of the same kind among $a_{\pm 2}, a_{\pm 3}, a_{\pm 4}$; each becomes a polynomial identity in $q$ and $q^{-1}$ once multiplied by the factors $1 - q^{2\rho}$ and $1 - q^{-2\rho}$, and since these factors are units they cancel again; this is where the unit hypothesis on $1 - q^m$ is used. That the values do not depend on $i$ is expected: these are products of simple reflections of minimal length in their conjugacy classes, on which Hecke characters are constant \cite[Ch.~8]{geckpfeiffer2000}. A check at $q = 1$: $[3,1,1]$ is the exterior square of the four-dimensional standard representation of $S_5$, whose character on a $3$-cycle, a double transposition and a $4$-cycle is $0$, $-2$ and $0$, matching $h^2$, $h^2-2$ and $-h$ at $h = 0$.
