Let $K$ be a commutative ring and $q \in K$ a unit. On the two-dimensional block $V_{(2,1)}$ of $H_3(q)$, realised by the Temperley--Lieb matrices \cite{jones1987, kassel2008} $E_0 = \begin{pmatrix} q + q^{-1} & 1 \\ 0 & 0 \end{pmatrix}$ and $E_1 = \begin{pmatrix} 0 & 0 \\ 1 & q + q^{-1} \end{pmatrix}$ with $\sigma_i \mapsto q - E_i$, the generators act by
$$
  \sigma_0 \mapsto \begin{pmatrix} -q^{-1} & -1 \\ 0 & q \end{pmatrix}, \qquad
  \sigma_1 \mapsto \begin{pmatrix} q & 0 \\ -1 & -q^{-1} \end{pmatrix}.
$$
These matrices satisfy $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. Write $\chi_{(2,1)}$ for the trace on $V_{(2,1)}$. For every $k \geq 0$:

1. $(q + q^{-1})\, \chi_{(2,1)}(\sigma_0^{2k}\sigma_1) = q^{2 - 2k} - q^{2k - 2}$.
2. $\chi_{(2,1)}(\sigma_0^{2k}) = q^{2k} + q^{-2k}$. More generally, $\chi_{(2,1)}(\sigma_0^{n}) = q^n + (-q^{-1})^n$ for every $n \geq 0$.

The statement is multiplied through by $[2]_q = q + q^{-1}$, so it needs no division. As an immediate consequence, when $[2]_q$ is a unit in $K$,
$$
  \chi_{(2,1)}(\sigma_0^{2k}\sigma_1) = -\frac{q^{2k-2} - q^{2-2k}}{q + q^{-1}} .
$$
It vanishes at $k = 1$ for every $q$, with no hypothesis on $[2]_q$: $\sigma_0^2\sigma_1$ is conjugate in $B_3$ to $\sigma_0\sigma_1\sigma_0$, which acts by the swap matrix (Proposition \ref{prop:photon-vertex-cubic-and-trace-signs}, part 4). By a Markov stabilisation the closure of $\sigma_0^{2k}\sigma_1 \in B_3$ is the closure of $\sigma_0^{2k} \in B_2$, the torus link $T_{2,2k}$. The off-diagonal entry of the matrix of $\sigma_0^n$ is $-a_n$, where $a_n$ is the coefficient of $\sigma$ in the closed form of the normal form $\operatorname{NF}(\sigma^n) = b_n + a_n\sigma$ in $H_2(q)$ (Proposition \ref{prop:h2-writhe-index-character}, part 1); the same Lucas closed form $(q + q^{-1})\,a_n = q^n - (-q^{-1})^n$ drives both computations.
