*Let $F$ be a nontrivial commutative ring and $y \in F$ a root of $y^3 - 2y^2 + 3y - 1$, with $\varepsilon = y^2 - y + 1$ and $\theta = -(\varepsilon + \varepsilon^2)$, as in the [pre-Archimedean $5_2$ class](#prop:pre-archimedean-five-two-bloch-class). Then in $\mathcal{P}(F)$*

$$
  3 \cdot \bigl(3[y]\bigr) \;=\; 3 \cdot \bigl(2[\theta] + 2[\varepsilon]\bigr) .
$$

*So the three-tetrahedron class and the layered four-tetrahedron class of $S^3 \setminus 5_2$ differ at most by an element of order $3$.*

*Proof.* Everything lives among the units $\pm\varepsilon^k$, because $\varepsilon^3 + \varepsilon^2 = 1$ makes $1 - (\pm\varepsilon^k)$ again of that form for twelve of them: for instance $1 - \varepsilon = \varepsilon^5$, $1 - \varepsilon^2 = \varepsilon^3$ and $1 - \theta = \varepsilon^{-3}$. A five-term relation at a pair of these units therefore has all five arguments of the same form, and the relations become integer vectors on twelve symbols. Row reduction over $\mathbb{Z}$ shows that $6[y] - 6[\theta]$ is a combination of seven of them, at the pairs

$$
  (\varepsilon, \varepsilon + \varepsilon^2),\ (\varepsilon, \varepsilon^2),\ (-\varepsilon, \varepsilon^2),\ (-\varepsilon, -\varepsilon^{-4}),\ (\varepsilon^{-1}, \varepsilon),\ (\varepsilon^{-1}, \varepsilon^{-2}),\ (-\varepsilon^{-1}, \varepsilon^{-2}),
$$

with coefficients $3, -2, -3, 2, -1, 2, -1$. Each relation is checked by writing out the inverses as polynomials in $\varepsilon$. Hence $6[y] = 6[\theta]$. The [pre-Archimedean $5_2$ class](#prop:pre-archimedean-five-two-bloch-class) gives $[y] = 2[\varepsilon]$, so $3(2[\theta] + 2[\varepsilon]) = 6[\theta] + 6[\varepsilon] = 6[y] + 3[y] = 9[y]$. $\square$

**Remark (not part of the proved statement).** Since $\theta = 1 - 1/y$, the gap $[\theta] - [y]$ is an instance of the symmetry $[z] = [1 - 1/z]$, which Suslin's five-term relations imply only up to $6$-torsion over a general field and exactly over an algebraically closed one \cite{dupont-sah1982}. So over $\mathbb{C}$ the two classes are equal; that step is cited, not formalised. Over the trace field itself, equality is not decided here. Every regulator into a torsion-free group takes the same value on both classes; for the Bloch–Wigner function this gives $D(2[\theta] + 2[\varepsilon]) = D(3[y]) = \mathrm{Vol}(5_2)$.
