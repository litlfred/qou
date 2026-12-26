Let $R$ be a commutative ring and let $R(\!(q)\!)$ be the ring of formal Laurent series in $q$ over $R$, with finitely many negative exponents. For $s \in \{q, q^{-1}\}$ and $j \ge 1$ the element $1 - s^{j}$ is a unit of $R(\!(q)\!)$. For $m \in \mathbb{Z}$ and $n \ge 0$ put
$$
  t_{m,n}(s) = \frac{(-1)^n\, s^{\,n(n+1)/2 + mn}}{(s;s)_n^{2}}, \qquad
  (s;s)_n = \prod_{j=1}^{n} (1 - s^{j}), \qquad
  H_n(s) = \sum_{j=1}^{n} \frac{1 + s^{j}}{1 - s^{j}} .
$$
Fix any $e \in R(\!(q)\!)$ and put
$$
  G^{0}_{m}(s) = \sum_{n \ge 0} t_{m,n}(s), \qquad
  G^{1}_{m}(s; e) = \sum_{n \ge 0} t_{m,n}(s)\,\bigl(2m + e + 2H_n(s)\bigr).
$$
Both sums converge in $R(\!(q)\!)$: the lowest power of $q$ in $t_{m,n}(q)$ is $n(n+1)/2 + mn \ge n - (2m^2 + 1)$, and $t_{m,n}(q^{-1}) = t_{-m,n}(q)$; and $G^{1}_{m}(s; e) = (2m + e)\,G^{0}_{m}(s) + \sum_n t_{m,n}(s)\,2H_n(s)$ with $H_n(s)$ a power series. Write $W_m(s; e)$ for the $2 \times 2$ matrix with rows $\bigl(G^{0}_{m}(s), G^{1}_{m}(s;e)\bigr)$ and $\bigl(G^{0}_{m+1}(s), G^{1}_{m+1}(s;e)\bigr)$, and $J = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$ (not the $J$ of Proposition \ref{prop:figure-eight-stokes-leading}). Then:

1. *(Recurrence.)* For every $m \in \mathbb{Z}$, both $y_m = G^{0}_{m}(q)$ and $y_m = G^{1}_{m}(q; e)$ satisfy
$$
  y_{m+1} - (2 - q^{m})\, y_m + y_{m-1} = 0 ,
$$
and both $y_m = G^{0}_{m}(q^{-1})$ and $y_m = G^{1}_{m}(q^{-1}; -e)$ satisfy the same recurrence with $q$ replaced by $q^{-1}$.
2. *(Determinant.)* For every $m \in \mathbb{Z}$,
$$
  G^{0}_{m}(q)\, G^{1}_{m+1}(q;e) - G^{1}_{m}(q;e)\, G^{0}_{m+1}(q) = 2 ,
$$
and the same holds with $q, e$ replaced by $q^{-1}, -e$. That is, $\det W_m(q; e) = \det W_m(q^{-1}; -e) = 2$, equivalently $W_m J W_m^{\mathsf T} = 2J$ on both sides.
3. *(Cocycle.)* For all $m, \ell \in \mathbb{Z}$ there is a matrix $P_{m,\ell}$ with entries in $\mathbb{Z}[T, T^{-1}]$ and determinant $1$, independent of $R$ and of $e$, such that for $i, j \in \{0, 1\}$
$$
  G^{0}_{m+i}(q)\, G^{1}_{\ell+j}(q;e) - G^{1}_{m+i}(q;e)\, G^{0}_{\ell+j}(q) = 2\,(P_{m,\ell})_{ij}(q),
$$
$$
  G^{0}_{m+i}(q^{-1})\, G^{1}_{\ell+j}(q^{-1};-e) - G^{1}_{m+i}(q^{-1};-e)\, G^{0}_{\ell+j}(q^{-1}) = 2\,(P_{m,\ell})_{ij}(q^{-1}).
$$
In matrix form, $W_m(s) J\, W_\ell(s)^{\mathsf T} = 2\, P_{m,\ell}(s)$ for $s = q$ and $s = q^{-1}$. Explicitly, let $u, v \colon \mathbb{Z} \to \mathbb{Z}[T^{\pm 1}]$ be the solutions of $y_{k+1} = (2 - T^{k})\, y_k - y_{k-1}$ with $(u_0, u_1) = (1, 0)$ and $(v_0, v_1) = (0, 1)$; then $(P_{m,\ell})_{ij} = u_{m+i} v_{\ell+j} - v_{m+i} u_{\ell+j}$.
4. *(Symmetry.)* For every $m \in \mathbb{Z}$,
$$
  G^{0}_{m}(q^{-1}) = G^{0}_{-m}(q), \qquad G^{1}_{m}(q^{-1}; -e) = -\,G^{1}_{-m}(q; e),
$$
so that
$$
  W_m(q^{-1}; -e) = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix} W_{-m-1}(q; e) \begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix} .
$$
If $4 \ne 0$ in $R$, then for no $m$ and no $e$ is $W_m(q^{-1}; -e) = W_{-m}(q; e)\,\mathrm{diag}(1, -1)$.
5. *(Fundamental solution.)* If $z \colon \mathbb{Z} \to R(\!(q)\!)$ satisfies the recurrence of part 1 at $s = q$, then for every $m$
$$
  2 z_m = \bigl(z_0\, G^{1}_{1} - G^{1}_{0}\, z_1\bigr)\, G^{0}_{m} + \bigl(G^{0}_{0}\, z_1 - z_0\, G^{0}_{1}\bigr)\, G^{1}_{m},
$$
with $G^{0}_{k} = G^{0}_{k}(q)$ and $G^{1}_{k} = G^{1}_{k}(q; e)$.

For $m \ge 0$ and $e = E_1(q) = 1 - 4\sum_{n \ge 1} q^n/(1 - q^n)$ the series $G^{0}_{m}(q)$ and $G^{1}_{m}(q; e)$ are the power series of Proposition \ref{prop:figure-eight-stokes-leading}, and part 2 is the determinant $\det W_m(q) = 2$ stated there. This is Theorem 9 of Garoufalidis, Gu and Mariño \cite{garoufalidis-gu-marino2023peacock}, extended to every integer index, with the $q \mapsto q^{-1}$ law (53) of the source corrected; that side carries the constant $-e$.

**The constant $e$ is free.** In every part $e$ is an arbitrary Laurent series. Changing $e$ adds a multiple of the solution $G^{0}$ to the solution $G^{1}$, which changes neither the recurrence nor any of the determinants above.

**Two misprints in the source.** The source extends the series to the other side by $G^{j}_{m}(q^{-1}) = (-1)^{j} G^{j}_{m}(q)$; part 4 shows that the index on the right must be $-m$. The source prints the matrix symmetry as $W_m(q^{-1}) = W_{-m}(q)\,\mathrm{diag}(1, -1)$. The rows of $W_m$ carry the indices $m$ and $m+1$, so the correct law exchanges the rows and uses $W_{-m-1}$. The printed form cannot hold where $4 \ne 0$: its two sides have determinants $2$ and $-2$.

**No division by $2$.** The matrix identity of part 3 is stated as $W_m J W_\ell^{\mathsf T} = 2P_{m,\ell}$, not $\tfrac12 W_m J W_\ell^{\mathsf T} \in \mathrm{SL}(2)$, so it holds over every commutative ring, including those in which $2$ is not invertible. If $2$ is invertible in $R$, it follows from parts 2 and 5 that the two columns $G^{0}(q)$, $G^{1}(q;e)$ form a basis of the solutions of the recurrence: part 5 writes every solution in terms of them, and if $a\,G^{0}_{m} + b\,G^{1}_{m} = 0$ for all $m$ then $W_0(q;e)$ kills $(a, b)$, so $a = b = 0$ because $\det W_0 = 2$ is a unit.
