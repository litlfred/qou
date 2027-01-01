Every particle interaction in the Descartes universe encodes as a :defterm[transfer matrix]{#transfer-matrix-operator} $T_{K_1, K_2}(q) \in \mathrm{M}_2(\mathbb{Z}[q^{\pm 1/2}])$ acting on the Gröbner--Shirshov ideal of the Iwahori--Hecke algebra, specializing the ring-first [Hecke transfer matrix operator](#meqou-foundations:def:hecke-transfer-matrix-operator) $T(h; c, d)$ at $h = q - q^{-1}$ to knot-pair crossings.

Let $K_1, K_2$ be two building-block knots meeting at a crossing in a braid word $\beta \in B_n$. The knot-pair transfer matrix is $T_{K_1, K_2}(q) := T(q - q^{-1}; c_{K_1, K_2}, d_{K_1, K_2})$, where the **:refterm[crossing coefficients]{#chebyshev-torus-coefficients}** $(c_{K_1, K_2}, d_{K_1, K_2}) \in \mathbb{Z}[q^{\pm 1/2}]^2$ are assigned from the knot types by

$$
  c_{K_1, K_2}
  =
  \frac{J_{K_1}(q) \cdot J_{K_2}(q)}{J_{K_1 \# K_2}(q)},
  \qquad
  d_{K_1, K_2}
  =
  -c_{K_1, K_2} \cdot \frac{q\,s}{1 + J_{K_1}(q) \cdot J_{K_2}(q)},
$$

with $J_K(q)$ the Jones polynomial of knot $K$ and $s = q^{1/2} - q^{-1/2}$ the Skein amplitude.

For the three nuclear crossing types (quarks as Borromean unknot components), $(T_+, T_-, T_0)$ specializes to:

| Crossing | $K_1$ | $K_2$ | $c$ | $d$ | Hecke element |
|----------|-------|-------|-----|-----|---------------|
| $\mathfrak{p}$-$\mathfrak{p}$ ($T_{pp} = T_+$) | $u$ | $u$ | $1$ | $0$ | $\sigma$ |
| $\mathfrak{n}$-$\mathfrak{n}$ ($T_{nn} = T_-$) | $d$ | $d$ | $1$ | $-(q - q^{-1})$ | $\sigma^{-1}$ |
| mixed ($T_{pn} = T_0$) | $u$ | $d$ | $1$ | $-\frac{1}{2}(q - q^{-1})$ | $\frac{1}{2}(\sigma + \sigma^{-1})$ |
