*Let $F$ be a nontrivial commutative ring and $y \in F$ a root of $y^3 - 2y^2 + 3y - 1$, with $\varepsilon = y^2 - y + 1$ and $\theta = -(\varepsilon + \varepsilon^2)$, as in the [pre-Archimedean $5_2$ class](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class).*

1. *In $\mathcal{P}(F)$ the class of the [four ideal tetrahedra](#prop:five-two-four-ideal-tetrahedra) of shapes $\theta, \varepsilon, \varepsilon, \theta$ and the class of the three tetrahedra of shape $y$ satisfy*

$$
  2[\theta] + 2[\varepsilon] \;=\; 3[y] + 2\bigl([y] + [1-y]\bigr), \qquad 3 \cdot 2\bigl([y] + [1-y]\bigr) = 0 .
$$

2. *If $x^2 - x + 1$ has a root in $F$, the two classes are equal. This holds over $\mathbb{C}$.*

3. *Over the trace field $\mathbb{Q}[y]/(y^3 - 2y^2 + 3y - 1)$ the two classes are different, and their difference has order $3$.*

*Proof.* Write $\sigma(x) = [x] + [1-x]$ and $\langle x \rangle = [x] + [x^{-1}]$. The idea is that $\theta = 1 - y^{-1}$, so $[\theta]$ and $[y]$ are related by the symmetries $x \mapsto 1-x$ and $x \mapsto x^{-1}$. Each symmetry changes a class only by a term that can be controlled.

*The symmetries.* The five-term relations at $(x, y)$ and at $(1-y, 1-x)$ have three terms in common, and their difference is $\sigma(x) = \sigma(y)$. This holds whenever $x$, $1-x$, $y$, $1-y$ and $x-y$ are units. In a five-term relation the arguments $a = y/x$ and $b = (1-x)/(1-y)$ can be chosen freely, and the fourth argument is $ab$. Adding the relations at $(x,y)$ and $(y,x)$ therefore gives $\langle a \rangle + \langle b \rangle = \langle ab \rangle$. Applied to $(a, b)$ and to $(ab, b^{-1})$, this gives $2\langle b \rangle = 0$. These are the relations of Dupont and Sah \cite{dupont-sah1982}, here over a ring in which the elements that occur are units.

*Item 1.* The elements $y$, $1-y$ and $\varepsilon$ are units, and so are $\theta$, $1 - \theta$ and $\theta - y = -(1+\varepsilon)$. Hence $\sigma(\theta) = \sigma(y)$, which reads $[\theta] = \sigma(y) - [y^{-1}]$. With $a = \varepsilon^{-1}$ and $b = y$ the last relation gives $2\langle y \rangle = 0$, that is $2[y^{-1}] = -2[y]$. So $2[\theta] = 2\sigma(y) + 2[y]$. Since $[y] = 2[\varepsilon]$ by the [pre-Archimedean $5_2$ class](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class), the first formula follows. For the second, everything lives among the units $\pm\varepsilon^k$, because $\varepsilon^3 + \varepsilon^2 = 1$ makes $1 - (\pm\varepsilon^k)$ again of that form for twelve of them. Row reduction over $\mathbb{Z}$ shows that $6[y] - 6[\theta]$ is a combination of the seven five-term relations at the pairs

$$
  (\varepsilon, \varepsilon + \varepsilon^2),\ (\varepsilon, \varepsilon^2),\ (-\varepsilon, \varepsilon^2),\ (-\varepsilon, -\varepsilon^{-4}),\ (\varepsilon^{-1}, \varepsilon),\ (\varepsilon^{-1}, \varepsilon^{-2}),\ (-\varepsilon^{-1}, \varepsilon^{-2}),
$$

with coefficients $3, -2, -3, 2, -1, 2, -1$. Hence $6[\theta] = 6[y]$, and so $6\sigma(y) = 0$.

*Item 2.* Let $\zeta^2 - \zeta + 1 = 0$. Then $1 - \zeta = \zeta^{-1}$, so $\sigma(\zeta) = \langle \zeta \rangle$. The product $(y - \zeta)(y - \zeta^{-1}) = y^2 - y + 1 = \varepsilon$ is a unit, so $\sigma(y) = \sigma(\zeta)$. Likewise $(1 - y\zeta)(1 - y\zeta^{-1}) = \varepsilon$ is a unit, so $2\langle\zeta\rangle = 0$ by the relation above with $a = y$ and $b = \zeta$. Hence $2\sigma(y) = 0$.

*Item 3.* It is enough to find an additive map to $\mathbb{Z}/3$ that does not kill $2\sigma(y)$. The polynomial $y^3 - 2y^2 + 3y - 1$ is irreducible modulo $2$, so $A = \mathbb{Z}[y]$ is a domain. In $A$ one has $(y-2)(y^2+3) = -5$, so $y - 2$ generates the kernel $\mathfrak{p}$ of the map $A \to \mathbb{F}_5$, $y \mapsto 2$. The local ring $A_{\mathfrak{p}}$ is a Noetherian domain with a principal maximal ideal, hence a valuation ring of the trace field, and every element of the trace field has a residue in $\mathbb{F}_5 \cup \{\infty\}$. Define $g$ on residues by

$$
  g(0) = 1,\quad g(1) = 0,\quad g(2) = 1,\quad g(3) = -1,\quad g(4) = 0,\quad g(\infty) = -1 \qquad \text{in } \mathbb{Z}/3 .
$$

Then $g(x^{-1}) = -g(x)$ and $g(1-x) = 1 - g(x)$, and $g$ satisfies the five-term relation at the pairs of distinct residues other than $0$, $1$ and $\infty$. If a residue is $0$, $1$ or $\infty$, or if $x$ and $y$ have the same residue, the five-term relation follows from these two symmetries and $3 = 0$. So $[x] \mapsto g(x \bmod \mathfrak{p})$ is well defined on $\mathcal{P}$. It sends $\sigma(y)$ to $1$ and $2\sigma(y)$ to $2 \neq 0$. By item 1 the difference has order $3$. $\square$

**Remark (not part of the proved statement).** Every regulator into a torsion-free group takes the same value on both classes; for the Bloch–Wigner function this gives $D(2[\theta] + 2[\varepsilon]) = D(3[y])$, which is [the volume of the complement of $5_2$](#thm:five-two-complement). The difference of order $3$ is invisible to the volume.
