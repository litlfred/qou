Let $R$ be a commutative ring and let $\mathbf{D}$ be an $R$-linear [braided monoidal category](#def:rigid-monoidal-category) with braiding $\beta$. For objects $X, Y$, let $D_\beta$ be the :refterm[odd Dirac operator]{#odd-dirac-operator} of the odd pair
$$
  x_+ = \beta_{X,Y} \colon X \otimes Y \to Y \otimes X, \qquad x_- = \beta_{Y,X} \colon Y \otimes X \to X \otimes Y
$$
on a biproduct $(X \otimes Y) \oplus (Y \otimes X)$ with inclusions $i_0, i_1$ and projections $p_0, p_1$. Then:

1. **The square is the monodromy.** $D_\beta \circ D_\beta = (\beta_{Y,X} \circ \beta_{X,Y}) \oplus (\beta_{X,Y} \circ \beta_{Y,X})$.
2. **The monodromy is the twist defect.** Suppose $T_X$, $T_Y$, $T_{X \otimes Y}$ and $T_{Y \otimes X}$ are isomorphisms satisfying the balancing axiom of a [quantum universe](#def:quantum-universe) for both orders of the factors,
$$
  T_{X \otimes Y} = \beta_{Y,X} \circ \beta_{X,Y} \circ (T_X \otimes T_Y), \qquad
  T_{Y \otimes X} = \beta_{X,Y} \circ \beta_{Y,X} \circ (T_Y \otimes T_X).
$$
Then
$$
  D_\beta \circ D_\beta = \bigl(T_{X \otimes Y} \circ (T_X^{-1} \otimes T_Y^{-1})\bigr) \oplus \bigl(T_{Y \otimes X} \circ (T_Y^{-1} \otimes T_X^{-1})\bigr).
$$
3. **Transparency.** $D_\beta \circ D_\beta = i_0 \circ p_0 + i_1 \circ p_1$, the identity of the biproduct, if and only if both monodromies are identities: $\beta_{Y,X} \circ \beta_{X,Y} = \mathrm{id}_{X \otimes Y}$ and $\beta_{X,Y} \circ \beta_{Y,X} = \mathrm{id}_{Y \otimes X}$.

The time operator $T$ is natural but not monoidal, and item 2 says that the square of the braiding Dirac operator measures exactly this failure on the pair $X, Y$. The balancing axiom is the one of Joyal and Street \cite{joyal1993}; see also Kassel \cite[§XIV.3]{kassel1995}. The construction uses only the braiding and the time operator of the category: no fibre functor, gauge group, weight or inner product enters.
