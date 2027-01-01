For integers $p \ge 2$ and $t \ge 1$, let $\beta_{p,t} = (\sigma_1 \sigma_2 \cdots \sigma_{p-1})^t \in B_p$; when $\gcd(p, t) = 1$, its closure is the torus knot $T(p, t)$. Write $J_N(\beta) \in \mathbb{Z}[u^{\pm 1}]$ ($q = u^4$) for the $N$-dimensional Jones polynomial normalised by $J_1 = 1$ \cite{murakami-murakami2001,rosso-jones1993,morton1995}.

1. **Rosso--Jones formula.** For coprime $p \ge 2$, $t \ge 1$, and every $N \ge 1$ (summing over the $N$ weights $y \in \{N - 1, N - 3, \dots, 1 - N\}$),

$$
  \bigl(u^{2N} - u^{-2N}\bigr)\, J_N(\beta_{p,t})
  \;=\; u^{-pt(N^2 - 1)} \sum_{y} u^{t y (p y - 2)} \bigl(u^{2 - 2py} - u^{2py - 2}\bigr).
$$

2. **Morton's formula.** For coprime $1 < s < t$ with genus $g = \tfrac{1}{2}(s - 1)(t - 1)$, $\beta_{s,t}$ and $\beta_{t,s}$ have identical $J_N$, satisfying

$$
  (q^N - 1)\, J_N \;=\; \sum_{j=0}^{N-1} \bigl(q^{e_1(j)} - q^{e_2(j)}\bigr),
$$

where $e_1(j) = st(j^2 - Nj) + (st - s - t)j - (g - 1)N + g$ and $e_2(j) = st(j^2 - Nj) + (st + s - t)j - (g - 1 + s)N + g + s - 1$.

3. **Trefoil cyclotomic expansion.** Over any commutative ring with unit $u$ ($q = u^4$),

$$
  J_N(\sigma_1^3) \;=\; \sum_{m=0}^{N-1} q^{-m(m+2)}\, (q^{1+N}; q)_m\, (q^{1-N}; q)_m.
$$
