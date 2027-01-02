*Let $R$ be a commutative ring and let $f \colon S_5 \to R^\times$ be a group homomorphism into the group of units of $R$. Set $\varepsilon = f((0\,1))$. Then $\varepsilon^2 = 1$, $f((x\,y)) = \varepsilon$ for every transposition $(x\,y)$ with $x \neq y$, and for every word $g = \tau_1 \cdots \tau_m$ of $m$ transpositions $\tau_k = (x_k\,y_k)$ ($x_k \neq y_k$),*

$$
  f(g) \;=\; \begin{cases} 1, & m \equiv 0 \pmod{2}, \\ \varepsilon, & m \equiv 1 \pmod{2}. \end{cases}
$$

Consequently every unit-valued character of the automorphism group $S_5$ of :refterm[Bring's surface]{#meqou-foundations:brings-surface} depends only on the permutation sign and is trivial on the alternating subgroup $A_5$: no scalar attached multiplicatively to elements of $S_5$ can detect the rotations in $A_5$. Any chirality sign read from the surface through such a scalar reduces to the sign twist of [the Bring orientation-twist proposition](#prop:bring-orientation-twist-flips-levi-grading); a finer chirality requires a representation of rank greater than one, or orientation data outside $S_5$.

> **Scope.** The restriction is to values in a commutative group of units. A related counting fact holds for directions in space: if $\Gamma(-u) = -\Gamma(u)$, then $\Gamma$ sums to zero over every finite set of nonzero vectors closed under $u \mapsto -u$, such as the vertices, face centres and edge midpoints of an icosahedron. The Lean class `NonAbelianIcosahedralChiralityPremise` asks for an odd $\Gamma$ that is nonzero at one chosen vector. It does not mention $A_5$ or say how the vector is chosen, and no instance is given.
