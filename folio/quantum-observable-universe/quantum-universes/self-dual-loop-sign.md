Let $S$ be a commutative ring and let $V$ have basis $e_0, e_1$. Consider a self-duality of $V$ whose cup is off the diagonal, $\cup = a\, e_0 \otimes e_1 + b\, e_1 \otimes e_0$ with $a, b \in S^{\times}$, and whose cap $\cap(e_i \otimes e_j) = c_{ij}$ satisfies the [snake identity](#def:snake-identity) with sign $\nu$: $(\cap \otimes \mathrm{id})(\mathrm{id} \otimes \cup) = \nu \cdot \mathrm{id}_V$. Then:

1. the cap is forced by the cup: $c_{00} = c_{11} = 0$, $c_{01} = \nu b^{-1}$, $c_{10} = \nu a^{-1}$, and the loop is $d = \cap \circ \cup = \nu\,(a b^{-1} + b a^{-1})$;
2. rescaling the cup by a unit, $\cup' = u \cup$, forces $\cap' = u^{-1} \cap$ and leaves the loop unchanged;
3. for $a = A$, $b = -A^{-1}$,
$$
  d = -\nu\,(A^{2} + A^{-2}).
$$
4. the cup is the single relation of the [vacuum algebra](#def:fundamental-object): writing $x$ and $y$ for the images of $e_0$ and $e_1$ in $\mathrm{Vac}(V) = S\langle x, y\rangle/(a\,xy + b\,yx)$, one has $xy = -a^{-1} b\, yx$, and for $a = A$, $b = -A^{-1}$ the vacuum algebra is the quantum plane $xy = A^{-2}\, yx$.

A symplectic snake, $\nu = -1$, gives $d = A^2 + A^{-2}$; the isotopy-invariant convention $\nu = 1$ gives Kauffman's loop $-A^2 - A^{-2}$ \cite{kauffman-lins1994}. The sign is part of the chosen duality data, not forced by $V$. The snake sign does not enter item 4: the vacuum algebra sees only the line of the cup, and rescaling the cup by a unit leaves its relation unchanged.
