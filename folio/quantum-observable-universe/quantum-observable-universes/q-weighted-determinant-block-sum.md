*Let $R$ be a commutative ring and $t \in R$. For an additive map $f \colon R^n \to R^n$ with matrix entries $a_{ij} = f(e_j)_i$, put*

$$
{\det}_t(f) = \sum_{\pi \in S_n} (-t)^{\operatorname{inv}(\pi)} \prod_{i=1}^{n} a_{i\,\pi(i)},
$$

*where $\operatorname{inv}(\pi)$ is the number of inversions. If $f_W \colon R^3 \to R^3$ and $f_V \colon R^2 \to R^2$ are additive and $f_W \oplus f_V$ is their block sum on $R^5 = R^3 \oplus R^2$, then*

$$
{\det}_t(f_W \oplus f_V) = {\det}_t(f_W)\,{\det}_t(f_V).
$$

This is the inversion-weighted determinant with commuting entries, not the quantum determinant of $\mathcal O_q(\mathrm{Mat}_n)$ of [the quantum volume form](#prop:quantum-volume-form), and the statement is proved for the split $5 = 3 + 2$ only. At $t = q^{-1}$ it reads: the $q$-volume form on $W \oplus V$ restricts to the product of those on $W$ and $V$ for block-diagonal maps.
