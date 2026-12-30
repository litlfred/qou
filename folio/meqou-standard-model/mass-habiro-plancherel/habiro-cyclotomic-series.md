Let $R$ be a commutative ring. For $n \ge 0$ write $(q;q)_n = \prod_{k=1}^{n} (1 - q^k) \in R[q]$, and for an element $z$ of any commutative ring write $(z;z)_n = \prod_{k=1}^{n} (1 - z^k)$. Let
$$
  \widehat{R[q]} \;=\; \varprojlim_N \, R[q] / \bigl((q;q)_N\bigr)
$$
be the ring of threads $x = (x_N)_{N \ge 0}$, $x_N \in R[q]/((q;q)_N)$, with $x_M \equiv x_N$ modulo $(q;q)_N$ whenever $N \le M$. For $R = \mathbb{Z}$ this is the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring}. A polynomial $p \in R[q]$ is the thread of its classes; in particular $q \in \widehat{R[q]}$.

1. *($q$ is a unit.)* $q$ is invertible in $\widehat{R[q]}$. Write $q^{-1}$ for its inverse.
2. *(Cyclotomic series.)* For every sequence $a_0, a_1, \ldots \in \widehat{R[q]}$ there is an element
$$
  \sum_{n \ge 0} a_n\, (q;q)_n \;\in\; \widehat{R[q]}
$$
whose level-$N$ component is the finite sum $\sum_{n<N} (a_n)_N\, (q;q)_n$. At level $N$ it agrees with the finite sum $\sum_{n<M} a_n (q;q)_n \in \widehat{R[q]}$ for every $M \ge N$.
3. *(Evaluation.)* Let $N \ge 1$, let $S$ be a commutative $R$-algebra and let $\zeta \in S$ satisfy $\Phi_N(\zeta) = 0$, where $\Phi_N$ is the $N$-th cyclotomic polynomial. Reading the level-$N$ component and substituting $q = \zeta$ is a well-defined ring homomorphism $\mathrm{ev}_\zeta : \widehat{R[q]} \to S$, with $\mathrm{ev}_\zeta(p) = p(\zeta)$ for $p \in R[q]$, so $\mathrm{ev}_\zeta(q) = \zeta$. On a cyclotomic series it is the finite sum
$$
  \mathrm{ev}_\zeta\Bigl(\sum_{n \ge 0} a_n (q;q)_n\Bigr) \;=\; \sum_{n=0}^{N-1} \mathrm{ev}_\zeta(a_n)\, (\zeta;\zeta)_n ,
$$
and the sum on the right may be cut at any $M \ge N$ instead of $N$ without changing its value.
4. *(Two examples.)* For $F = \sum_n (q;q)_n$ and $E = \sum_n (q^{-1};q^{-1})_n (q;q)_n$, and $\zeta$ as in part 3,
$$
  \mathrm{ev}_\zeta(F) = \sum_{n=0}^{N-1} (\zeta;\zeta)_n, \qquad
  \mathrm{ev}_\zeta(q^{-1}) = \zeta^{N-1}, \qquad
  \mathrm{ev}_\zeta(E) = \sum_{n=0}^{N-1} (\zeta^{N-1};\zeta^{N-1})_n\, (\zeta;\zeta)_n .
$$

No field, no domain and no primitivity of $\zeta$ is assumed: $\zeta$ is any root of $\Phi_N$ in any commutative $R$-algebra. The series $F$ is the Kontsevich–Zagier series \cite{zagier2001strange}, and $E$ is the cyclotomic expansion of the figure-eight knot found by Habiro \cite{habiro2000}; their values at a primitive complex $N$-th root of unity are, up to the choice of mirror image, the Kashaev invariants \cite{kashaev1997} of the trefoil and of the figure-eight knot. For $E$ and $\zeta = e^{2\pi i/N}$ the value is proved to be [the normalised coloured Jones polynomial of the figure-eight knot](#meqou-geometry-and-mass:prop:figure-eight-kashaev-habiro-reading); for the trefoil the identification is cited. Neither is part of the proposition, which concerns the ring elements and their images only. The ring $\widehat{\mathbb{Z}[q]}$ is due to Habiro \cite{habiro2004cyclotomic}.
