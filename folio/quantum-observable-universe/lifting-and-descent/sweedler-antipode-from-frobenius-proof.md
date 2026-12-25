*Part 1.* $G\Lambda = GX + G^2X = GX + X = \Lambda$, and $\varepsilon(G) = 1$. $X\Lambda = X^2 + XGX = 0 - GX^2 = 0$, and $\varepsilon(X) = 0$. The coefficient of $GX$ in $\Lambda$ is $1$, so $\lambda(\Lambda) = 1$.

*Part 2.* $\Delta$ is an algebra map, so
$$
  \Delta\Lambda = \Delta X + \Delta G\,\Delta X = (X \otimes 1 + G \otimes X) + (G \otimes G)(X \otimes 1 + G \otimes X) = X \otimes 1 + G \otimes X + GX \otimes G + 1 \otimes GX,
$$
using $G^2 = 1$ in the last term.

*Part 3.* Both sides are $k$-linear in $a$, and $1, G, X, GX$ span $H_4$, so it suffices to compare them on these four elements, using the values $\lambda(1) = \lambda(G) = \lambda(X) = 0$, $\lambda(GX) = 1$ and the multiplication table. For $a = 1$ only the last term survives and gives $1 = S(1)$. For $a = G$ only the second term survives, $\lambda(GX)\,G = G = S(G)$. For $a = X$, $\lambda(X) = \lambda(X^2) = \lambda(XGX) = 0$ and $\lambda(XG) = -1$, so the right side is $-GX = S(X)$. For $a = GX$, $\lambda(GX) = 1$ and $\lambda(GX \cdot X) = \lambda(GX \cdot G) = \lambda(GX \cdot GX) = 0$, since $GX \cdot G = -X$; so the right side is $X = S(GX)$. Reading part 2 as $\Lambda_{(1)} \otimes \Lambda_{(2)} = X \otimes 1 + G \otimes X + GX \otimes G + 1 \otimes GX$, the four terms are exactly $\Lambda_{(1)}\,\lambda(a\Lambda_{(2)})$.

*Part 4.* $S$ reverses products, so $S \circ S$ preserves them, and $a \mapsto GaG$ is an algebra map because $G^2 = 1$. Both are linear, so it suffices to compare them on the spanning set; on $1$ and $G$ both are the identity, $S(S(X)) = S(-GX) = -X = GXG$, and $S(S(GX)) = S(X) = -GX = G \cdot GX \cdot G$.
