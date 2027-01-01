> *General Volume 0 foundation:* The general ring-first coefficient recursions and constant-coefficient obstruction for formal $q$-difference equations are proved in Volume 0 ([formal $q$-difference coefficient recursions](#meqou-foundations:prop:q-difference-coefficient-recursions)).

Let $R$ be a commutative ring, $q \in R$, and let $F(\xi) = \sum_{k \ge 0} c_k\,\xi^k$ be a power series over $R$.

1. *(What a $q$-difference equation says.)* Let $p(\xi) = p_0 + p_1\xi + \dots + p_d\,\xi^d$. Then $F(q\xi) = p(\xi)\,F(\xi)$ if and only if, for every $k \ge 0$,
$$
(q^k - p_0)\,c_k \;=\; \sum_{j=1}^{\min(d,k)} p_j\,c_{k-j}.
$$
2. *(No constant coefficients.)* Let $R \neq 0$, and let $q$ and all $1 - q^k$ with $k \ge 1$ be units of $R$. There is a series $F$ with $c_2 = -1$ and $F(q\xi) = (1 - \xi)\,F(\xi)$ whose coefficients satisfy no recursion $c_{k+1} = \sum_{j=1}^{d} a_j\,c_{k+1-j}$ for all large $k$, whatever the depth $d$ and the constants $a_j \in R$.
3. *(Finitely many modes.)* Let $n_1, n_2, \dots$ be elements of $R$, and let $e_\lambda$, for $\lambda$ in a finite set $\Lambda$, be sequences with $e_\lambda(0) = 1$ and $n_k\,e_\lambda(k) = r_\lambda\,e_\lambda(k-1)$. Let $c_k = \sum_{\lambda} d_\lambda\,e_\lambda(k)$ and $N_k = n_1 n_2 \cdots n_k\,c_k$. Then, with $d = |\Lambda|$ and the elementary symmetric polynomials $e_j$ of the rates $r_\lambda$,
$$
N_{k+1} \;=\; \sum_{j=1}^{d} (-1)^{j-1}\,e_j(\{r_\lambda\})\;N_{k+1-j} \qquad (k + 1 \ge d).
$$

For $n_k = 1 - q^k$ the sequence $e_\lambda$ consists of the coefficients of the $q$-exponential $\sum_k (r_\lambda \xi)^k/(q;q)_k$, and $N_k = (q;q)_k\,c_k$. So a sum of $q$-exponentials has a recursion with constant coefficients for the numbers $N_k$. By item 2, already one $q$-exponential has none for the $c_k$.
