**Idea.** In Young's seminormal form the generator $\sigma_1$ acts diagonally on the tableau basis, because the entries $1$ and $2$ of a standard tableau are always adjacent in the corner: $2$ sits either to the right of $1$ or below it. So $\chi_\lambda(\sigma_1)$ is just a count of tableaux of two kinds, weighted by the two Hecke eigenvalues $q$ and $-q^{-1}$. For a self-conjugate shape, transposition matches the two kinds one-for-one, the weights combine into $q - q^{-1} = h$, and the coefficient is half the number of standard tableaux, which the hook-length formula supplies. The pair and triple characters of $[3,1,1]$ are a [separate statement](#conj:symbolic-character-table-pairs).

Throughout, $H_n$ is the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, $q$ generic, and $h = q - q^{-1}$.

**Step 1 — the seminormal form.** The irreducible $H_n$-module $S^\lambda$ has a basis $\{v_T\}$ indexed by standard Young tableaux $T$ of shape $\lambda$, on which $\sigma_i$ acts by $\sigma_i v_T = a_\rho\, v_T + b_T\, v_{s_i T}$, where $\rho$ is the axial distance (content of the cell of $i+1$ minus content of the cell of $i$), $a_\rho = h/(1 - q^{-2\rho})$, and the second term is absent when $s_i T$ is not standard \cite{hoefsmit1974}; at $q = 1$ it is Young's seminormal form of $S_n$. Two values of $a_\rho$ matter here: if $i, i+1$ are in the same row then $\rho = 1$ and $a_1 = h q^2/(q^2-1) = q$; if they are in the same column then $\rho = -1$ and $a_{-1} = h/(1-q^2) = -q^{-1}$. These are exactly the two roots of the Hecke quadratic, as they must be, since swapping $i$ and $i+1$ is then impossible and $v_T$ is an eigenvector.

**Step 2 — the single-generator character for every $\lambda$.** In any standard tableau, $1$ is at the corner $(0,0)$ and $2$ is at $(0,1)$ or $(1,0)$, the only cells it can occupy. So every $T$ is of exactly one of two kinds, row ($1,2$ in the same row) or column, and $\sigma_1$ is diagonal with entries $q$ and $-q^{-1}$. Writing $r_\lambda$ and $k_\lambda$ for the numbers of the two kinds,
$$
\chi_\lambda(\sigma_1) = r_\lambda q - k_\lambda q^{-1} = \frac{r_\lambda q^2 - k_\lambda}{q^2 - 1}\, h .
$$
The coefficient $c_\lambda = (r_\lambda q^2 - k_\lambda)/(q^2-1)$ lies in $\mathbb{Q}(q^2)$. This proves the first claim for every $n$, in particular for $n \leq 7$.

**Step 3 — self-conjugate shapes.** If $\lambda = \lambda'$, transposing a tableau gives a standard tableau of the same shape and exchanges the two kinds; transposing twice is the identity, so this is a bijection and $r_\lambda = k_\lambda$. Then $c_\lambda = r_\lambda (q^2-1)/(q^2-1) = r_\lambda$, an integer, and since $r_\lambda + k_\lambda = f^\lambda$ (the number of standard tableaux), $c_\lambda = f^\lambda/2$. The hook-length formula $f^\lambda = n!/\prod_{x} h(x)$ \cite{sagan2001} gives:

| $\lambda$ | hook lengths | $f^\lambda$ | $c_\lambda$ |
|:--:|:--:|:--:|:--:|
| $[2,1]$ | $3,1,1$ | $6/3 = 2$ | $1$ |
| $[3,1,1]$ | $5,2,1,2,1$ | $120/20 = 6$ | $3$ |
| $[3,2,1]$ | $5,3,1,3,1,1$ | $720/45 = 16$ | $8$ |
| $[4,1,1,1]$ | $7,3,2,1,3,2,1$ | $5040/252 = 20$ | $10$ |

which is the tabulated column.

**Lean.** `QOU.SchurWeyl.SigmaOneTrace.trace_genMat_one` is Step 2: the trace of the seminormal matrix `genMat q 1` of $\sigma_1$ is $|R_{\mathrm{row}}|\,q-|R_{\mathrm{col}}|\,q^{-1}$, with each diagonal entry identified through the axial distance $\pm1$. `trace_genMat_one_eq_coeff_mul` is the factorisation $c_\lambda h$ with $c_\lambda=(r_\lambda q^2-k_\lambda)/(q^2-1)$, and `trace_genMat_one_selfConj` is Step 3: $c_\lambda=|R_{\mathrm{row}}|$ and $2|R_{\mathrm{row}}|=f^\lambda$. The tabulated values $1,3,8,10$ are `QOU.BraidKnot.ClambdaColumn.clambda_21` to `clambda_4111`, through the hook-length formula. $\square$
