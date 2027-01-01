Let $R$ be any commutative ring, let $q \in R$, and let $F(\xi) = \sum_{k \ge 0} c_k\, \xi^k \in R[[\xi]]$ be a formal power series \cite{garoufalidis-le-2005}.

1. **Exact coefficient identity.** For any polynomial $p(\xi) = \sum_{j=0}^d p_j \xi^j \in R[\xi]$, one has $F(q\xi) = p(\xi)\, F(\xi)$ if and only if, for every $k \ge 0$,

$$
  (q^k - p_0)\, c_k \;=\; \sum_{j=1}^{\min(d, k)} p_j\, c_{k-j}.
$$

2. **Obstruction to constant-coefficient recursions.** If $R \neq 0$ and $q$ together with all $1 - q^k$ ($k \ge 1$) are units of $R$, then there exists a solution $F$ of $F(q\xi) = (1 - \xi)\, F(\xi)$ (with $c_2 = -1$) whose coefficients satisfy no finite-depth constant-coefficient recursion $c_{k+1} = \sum_{j=1}^d a_j\, c_{k+1-j}$ for all sufficiently large $k$, for any $d \ge 1$ and $a_j \in R$.

3. **Finite-mode normalised recursion.** Let $(n_k)_{k \ge 1}$ be a sequence in $R$, let $\Lambda$ be a finite set of modes with rates $r_\lambda \in R$ and sequences $e_\lambda(0) = 1$, $n_k\, e_\lambda(k) = r_\lambda\, e_\lambda(k - 1)$, and set $c_k = \sum_{\lambda \in \Lambda} d_\lambda e_\lambda(k)$ and $N_k = n_1 \cdots n_k\, c_k$. Then with $d = |\Lambda|$ and elementary symmetric polynomials $e_j$ of $\{r_\lambda\}$,

$$
  N_{k+1} \;=\; \sum_{j=1}^{d} (-1)^{j-1}\, e_j(\{r_\lambda\})\, N_{k+1-j}
  \qquad (k + 1 \ge d).
$$
