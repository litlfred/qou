*Let $\beta$ be an atomic braid and let $p(u) \in \mathbb{Z}[u]$ be its cleared Markov trace: $\mathrm{tr}_M(\beta)$ multiplied by its cyclotomic denominator $D(u)$ and by the power $u^{e}$ that removes negative exponents, as in the [Habiro completion](#prop:full-pole-structure-mass-trace). Then $p$ has a unique terminating $q$-Habiro expansion*

$$
  p(u)
  \;=\;
  \sum_{m=0}^{M} a_m(u) \, (u; u)_m,
  \qquad
  a_m \in \mathbb{Z}[u],\quad \deg a_m \le m,
$$

*whose depth is bounded by the degree: $M(M+1)/2 \le \deg p$, so $M \le \lceil \sqrt{2 \deg p}\, \rceil$.*

The expansion is of the cleared polynomial, not of the trace: dividing back by $D(u)$ need not keep the sum finite, and the trace itself is in general not an element of the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring} (every element of the Habiro ring has a value at every root of unity, while the Markov factor $z = u/(u^2+1)$ has a pole at the fourth root of unity $u = i$, so a trace that keeps a factor $u^2 + 1$ in its reduced denominator is not in the Habiro ring; compare item 3 of the [Habiro completion](#prop:full-pole-structure-mass-trace), which is not used here).

For a knot, the expansion of this shape is Habiro's. The colored Jones polynomials are $J_n(q) = \sum_{k \ge 0} c_{n,k}(q)\,H_k(q)$ with $H_k(q) \in \mathbb{Z}[q^{\pm1}]$ and a knot-independent cyclotomic kernel $c_{n,k}(q) = q^{-kn}(q^{n+1};q)_k\,(q^{n-1};q^{-1})_k$ that vanishes for $k \ge n \ge 1$, so the sum terminates at each color; at $n = 0$ the same sum defines an element of the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring}, and replacing $q^n$ by a variable gives an element of the colored Habiro ring \cite[§2.2, eqs. (2)--(4)]{garoufalidis-kashaev-descendants2023}. The same paper records a second realization of the colored Jones polynomials through braiding operators at roots of unity built from solutions of the pentagon identity \cite[Abstract and §3]{garoufalidis-kashaev-descendants2023}. Both statements concern knot invariants; the application of the expansion to the cleared Markov trace of an atomic braid is made here and is not in that source.
