*Let $R$ be a commutative ring, let $S_5$ act on five-strand weight vectors $y \in R^5$ by the **Bring orientation twist** $g \cdot y = \operatorname{sgn}(g)\,(y \circ g^{-1})$ ([holomorphic differentials on Bring's surface](#prop:bring-holomorphic-differentials)), and let $Y = (-2, -2, -2, 3, 3) \in R^5$ be the trace-zero $(3, 2)$ **Levi grading**. Then:*

1. *Symmetric relabelling $y \mapsto y \circ g^{-1}$ by the first-block swap $(0\,1)$ or the second-block swap $(3\,4)$ fixes $Y$.*
2. *Under the Bring orientation twist, $(0\,1) \cdot Y = -Y$ and $(3\,4) \cdot Y = -Y$, whereas the even double swap $(0\,1)(3\,4)$ fixes $Y$: each of these three Klein-four elements acts on $Y$ by its permutation sign.*
3. *If $2$ is not a zero divisor in $R$ ($2r = 0 \implies r = 0$), every vector $y \in R^5$ fixed by the twisted action of both $(0\,1)$ and $(1\,2)$ is zero.*

Extending item 2 from the Klein-four swaps $\{(0\,1), (3\,4), (0\,1)(3\,4)\}$ to all twelve elements of the $(3, 2)$ block subgroup $S_3 \times S_2 \subset S_5$ is carried out element by element in [the Levi-grading orientation proposition](#prop:levi-grading-sign-is-bring-orientation); the proposition above checks the two block swaps and their product.

> **Scope.** If five-strand weights carry $H^0(K)$ of Bring's surface rather than the untwisted permutation module, the odd swaps of $S_3 \times S_2$ exchange $Y$ and $-Y$. The sign of $Y$ is then not invariant data of the sign-twisted $S_3 \times S_2$-module, and choosing a sign breaks that symmetry to its even subgroup. Thus the sign-twisted $S_3 \times S_2$ action alone cannot fix the sign of the Levi grading; other upstream sources are not excluded, and the sign of $Y$ stays open.
