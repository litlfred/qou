*Let $\mathbf{D}$ be a preadditive category, let $X_0 \xrightarrow{d_0} X_1 \xrightarrow{d_1} X_2$ and $X_2 \xrightarrow{\delta_1} X_1 \xrightarrow{\delta_0} X_0$ be morphisms with no condition on $d_1 \circ d_0$ or $\delta_0 \circ \delta_1$, and let $D$ be the [odd Dirac operator](#meqou-foundations:def:odd-dirac-operator) of the Hodge pair $x_+ = d_0 \circ p_{X_0} + \delta_1 \circ p_{X_2}$, $x_- = i_{X_0} \circ \delta_0 + i_{X_2} \circ d_1$ on $(X_0 \oplus X_2) \oplus X_1$. Write $F = d_1 \circ d_0 \colon X_0 \to X_2$ for the curvature and $F' = \delta_0 \circ \delta_1 \colon X_2 \to X_0$ for the cocurvature. Then:*

1. ***Laplacian plus curvature.*** *The square of $D$ is the Hodge Laplacian of [the flat case](#meqou-foundations:thm:odd-dirac-square-laplacian) plus the two curvature blocks on the even part:*
$$
  D \circ D = \Bigl( (\delta_0 d_0) \oplus (d_1 \delta_1) + i_{X_2} F\, p_{X_0} + i_{X_0} F'\, p_{X_2} \Bigr) \oplus \bigl( d_0 \delta_0 + \delta_1 d_1 \bigr).
$$
2. ***The curvature is read off the square.*** *The $X_0 \to X_2$ block of $x_- \circ x_+$ is $F$ and its $X_2 \to X_0$ block is $F'$.*
3. ***Flatness.*** *$x_- \circ x_+$ is the block-diagonal Hodge Laplacian exactly when $F = 0$ and $F' = 0$.*

On cochains the even part $X_0 \oplus X_2$ holds functions and $2$-cochains, and the curvature block is the cellular form of Clifford multiplication by the curvature $2$-form, the term $c(F)$ of the Weitzenböck–Lichnerowicz formula \cite{lichnerowicz1963}.

**Proof.** The even Laplacian is $x_- \circ x_+$, the composite of $x_+ = d_0 p_{X_0} + \delta_1 p_{X_2}$ and $x_- = i_{X_0}\delta_0 + i_{X_2} d_1$. Composition is bilinear, so it expands into four terms, one for each choice of a summand of $x_+$ and a summand of $x_-$: $i_{X_0}\delta_0 d_0 p_{X_0}$, $i_{X_2} d_1\delta_1 p_{X_2}$, $i_{X_2} d_1 d_0 p_{X_0}$ and $i_{X_0}\delta_0\delta_1 p_{X_2}$. The first two are the Hodge Laplacians on $X_0$ and $X_2$. In the flat case the last two vanish because $d_1 d_0 = 0$ and $\delta_0 \delta_1 = 0$; here they remain, and they are the curvature blocks. The odd Laplacian $x_+ \circ x_-$ needs no hypothesis in either case and is $d_0\delta_0 + \delta_1 d_1$. The [square of an odd Dirac operator](#meqou-foundations:thm:odd-dirac-square-laplacian) is the block sum of the two Laplacians, which gives item 1.

For item 2, compose the even Laplacian with $i_{X_0}$ on the right and $p_{X_2}$ on the left. The biproduct relations kill every term that does not start in $X_0$ and end in $X_2$, and leave $d_1 d_0 = F$. The same with $i_{X_2}$ and $p_{X_0}$ leaves $F'$. For item 3, if the even Laplacian is block diagonal then both off-diagonal blocks are zero, so $F = F' = 0$ by item 2; conversely, if both vanish the extra terms of item 1 are zero. $\square$
