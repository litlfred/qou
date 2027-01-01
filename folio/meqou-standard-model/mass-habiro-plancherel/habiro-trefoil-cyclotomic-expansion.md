Let $A$ be a commutative ring, $u \in A$ a unit and $N \ge 1$. Put $n = N - 1$, $v = u^2$, $q = u^4$ and $T_j = (-1)^{n-j}\, u^{2j(j+1) - n(n+2)}$ for $0 \le j \le n$, and write $(q^{1+N};q)_m$, $(q^{1-N};q)_m$ as in Proposition \ref{prop:habiro-coloured-jones-root-value}.

1. In $A$,
$$
  u^{-3n(n+2)} \sum_{j=0}^{n} T_j^{3}\,\bigl(v^{2j+1} - v^{-(2j+1)}\bigr)
  \;=\;
  \bigl(v^{N} - v^{-N}\bigr) \sum_{m=0}^{N-1} q^{-m(m+2)}\,(q^{1+N};q)_m\,(q^{1-N};q)_m .
$$
2. For $k \ge 0$ let $[k]_v = \sum_{i=0}^{k-1} v^{k-1-2i}$ be the balanced quantum integer, so that $(v - v^{-1})\,[k]_v = v^k - v^{-k}$. If $[N]_v$ is a unit in $A$, the Rosso–Jones sum
$$
  J_N(u) \;=\; \frac{u^{-3n(n+2)} \sum_{j=0}^{n} T_j^{3}\,[2j+1]_v}{[N]_v}
$$
satisfies
$$
  J_N(u) \;=\; \sum_{m=0}^{N-1} q^{-m(m+2)}\,(q^{1+N};q)_m\,(q^{1-N};q)_m .
$$

$J_N(u)$ is the colour-$N$ Jones polynomial of the right-handed trefoil, the closure of $\sigma_1^3 \in B_2$ (three positive crossings), at $q = u^4$, normalised so that $J_1 = 1$. This is the twist-eigenvalue formula of Rosso and Jones \cite{rosso-jones1993}, [proved for all torus knots](#meqou-geometry-and-mass:thm:torus-knot-n-dim-jones). Part 2 therefore exhibits, in this normalisation, the cyclotomic coefficients $C_m = q^{-m(m+2)}$ of the trefoil, whose existence for every knot is [Habiro's theorem](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion) \cite{habiro2008}. Replacing $q$ by $q^{-1}$ multiplies $(q^{1+N};q)_m(q^{1-N};q)_m$ by $q^{-m(m+1)}$, so these coefficients are the image of the coefficients $q^m$ of $K_{(1,1)}$ in Proposition \ref{prop:habiro-double-twist-kashaev} and of $K_1$ in [the twist-knot coloured Jones theorem](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots). That is as it should be: $K_1$ is the left-handed trefoil, the mirror image of the closure of $\sigma_1^3$, and mirroring a knot replaces $q$ by $q^{-1}$ in its coloured Jones polynomials. If the ring is a field, $[N]_v$ is a unit when $u^4 \ne 1$ and $u^{4N} \ne 1$. Part 1 has no hypothesis on $u$: it is part 2 with the denominator $(v - v^{-1})[N]_v = v^N - v^{-N}$ multiplied out, and it holds also when $q$ is a root of unity, where both sides are $0$ if $v^{2N} = 1$. Taking $C_m = q^{-m(m+2)}$ in the Habiro ring, Proposition \ref{prop:habiro-coloured-jones-root-value} identifies $\mathrm{ev}_\zeta(J_N(C))$ with the value at $\zeta$ of the single element $\sum_m q^{-m(m+2)}(q;q)_m^2$.
