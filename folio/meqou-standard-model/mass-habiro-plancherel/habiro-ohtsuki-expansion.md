Let $R$ be a commutative ring, and let $\widehat{R[q]}$, the unit $q^{-1}$ and the cyclotomic series $\sum_n a_n (q;q)_n$ be as in Proposition \ref{prop:habiro-cyclotomic-series}. Let
$$
  \widehat{R[h]} \;=\; \varprojlim_N \, R[h]/(h^N)
$$
be the ring of threads $y = (y_N)_{N \ge 0}$, $y_N \in R[h]/(h^N)$, with $y_M \equiv y_N$ modulo $h^N$ whenever $N \le M$. For $p \in R[q]$ write $p(1+h) \in R[h]$ for the substitution $q = 1 + h$.

1. *(The map.)* For every $N$, $h^N$ divides $(q;q)_N|_{q=1+h} = \prod_{k=1}^{N} \bigl(1 - (1+h)^k\bigr)$. Consequently the substitution $q = 1 + h$ at every level defines a ring homomorphism
$$
  \Omega : \widehat{R[q]} \to \widehat{R[h]}, \qquad \Omega(p)_N = p(1+h) \bmod h^N \quad (p \in R[q]),
$$
so that $\Omega(q) = 1 + h$.
2. *(Cyclotomic series.)* For every sequence $a_n \in \widehat{R[q]}$ and every $N$,
$$
  \Omega\Bigl(\sum_{n \ge 0} a_n (q;q)_n\Bigr)_N \;=\; \sum_{n=0}^{N-1} \Omega(a_n)_N \cdot (q;q)_n|_{q=1+h} \bmod h^N .
$$
3. *(Level $2$.)* For $F = \sum_n (q;q)_n$ and $E = \sum_n (q^{-1};q^{-1})_n (q;q)_n$,
$$
  \Omega(q^{-1})_2 = 1 - h, \qquad \Omega(F)_2 = 1 - h, \qquad \Omega(E)_2 = 1 \qquad \text{in } R[h]/(h^2).
$$

$\Omega$ is the expansion of an element of the Habiro ring around $q = 1$ \cite{habiro2004cyclotomic}. Since it is a ring homomorphism, every algebraic identity between elements of $\widehat{R[q]}$ holds between their expansions, with no convergence argument. Part 3 computes the terms of order $h$: for $R \ne 0$, $q^{-1}$ and $F$ have the nonzero linear term $-h$, while $E$ has none.
