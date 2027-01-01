> *General Volume 1 foundation:* The Rosso--Jones and Morton formulas for torus knots $T(p, t)$ and Habiro's trefoil expansion are proved in Volume 1 ([torus-knot $N$-dimensional Jones polynomials](#meqou-geometry-and-mass:thm:torus-knot-n-dim-jones)).

For a braid $\beta$ and $N \ge 1$ let $J_N(\beta) \in \mathbb{Z}[u^{\pm 1}]$ be the coloured Jones polynomial of the closure of $\beta$, in the variable $q = u^4$: close all strands of $\beta$ but the first, each coloured by the $N$-dimensional irreducible representation; the result acts on the first strand by the number $J_N(\beta)$ \cite{murakami-murakami2001}. So $J_1 = 1$, and the unknot has value $1$. For $p \ge 2$ and $t \ge 1$ put $\beta_{p,t} = (\sigma_1 \sigma_2 \cdots \sigma_{p-1})^t \in B_p$. If $p$ and $t$ are coprime, the closure of $\beta_{p,t}$ is the torus knot $T(p,t)$.

1. **Rosso–Jones formula.** For coprime $p \ge 2$, $t \ge 1$ and every $N \ge 1$, the sum being over the $N$ weights $y = N-1, N-3, \dots, 1-N$ of the colour,
$$
  \bigl(u^{2N} - u^{-2N}\bigr)\, J_N(\beta_{p,t})
  \;=\; u^{-pt(N^2-1)} \sum_{y} u^{\,t y (p y - 2)} \bigl(u^{2 - 2py} - u^{2py - 2}\bigr).
$$

2. **Morton's formula.** Let $1 < s < t$ be coprime and $g = \tfrac12 (s-1)(t-1)$. Then $\beta_{s,t}$ and $\beta_{t,s}$ have the same coloured Jones polynomials $J_N$, and
$$
  (q^N - 1)\, J_N \;=\; \sum_{j=0}^{N-1} \bigl(q^{e_1(j)} - q^{e_2(j)}\bigr),
$$
$$
  e_1(j) = st(j^2 - Nj) + (st - s - t)j - (g-1)N + g, \qquad
  e_2(j) = st(j^2 - Nj) + (st + s - t)j - (g - 1 + s)N + g + s - 1 .
$$

3. **The trefoil.** Let $u$ be a unit of a commutative ring. The value of $J_N(\sigma_1^3)$ at $u$ is Habiro's sum
$$
  \sum_{m=0}^{N-1} q^{-m(m+2)}\,(q^{1+N};q)_m\,(q^{1-N};q)_m ,
$$
and $[N]_{u^2}$ times this value is the numerator of the Rosso–Jones sum in [the cyclotomic expansion of the trefoil](#prop:habiro-trefoil-cyclotomic-expansion).

Formula 1 is due to Rosso and Jones \cite{rosso-jones1993}, formula 2 to Morton \cite{morton1995}. Both are identities with integer coefficients, so they hold at every unit $u$ of every commutative ring. For $t = 3$ and $p = 2$ the coefficients $q^{-m(m+2)}$ of item 3 are the trefoil's cyclotomic coefficients, whose existence [Habiro's theorem](#thm:knot-cyclotomic-expansion) \cite{habiro2008} guarantees.
