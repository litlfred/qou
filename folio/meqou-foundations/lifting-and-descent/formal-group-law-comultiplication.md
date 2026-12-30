Let $F$ be a formal group law over a commutative ring $R$ in coordinates indexed by a finite set $\iota$ ([formal group laws](#prop:gm-formal-group-law)). Write $R[[X]]$ for $R[[X_j : j \in \iota]]$, and identify the completed tensor product $R[[X]] \mathbin{\widehat\otimes} R[[X]]$ with $R[[X_j \otimes 1, 1 \otimes X_j]]$. Define
$$
  \Delta f = f\bigl(F(X \otimes 1, 1 \otimes X)\bigr), \qquad \varepsilon f = f(0).
$$

1. $\Delta$ is an algebra map with $\Delta X_j = F_j(X \otimes 1, 1 \otimes X)$.
2. $\Delta$ is coassociative, $(\Delta \mathbin{\widehat\otimes} \mathrm{id})\Delta = (\mathrm{id} \mathbin{\widehat\otimes} \Delta)\Delta$, and this identity is the associativity axiom of $F$.
3. $\varepsilon$ is a counit for $\Delta$, and the two counit laws are the two unit axioms of $F$.
4. For the affine law $F = (X_0 + Y_0 + X_0Y_0,\ X_1 + Y_1 + X_0Y_1)$, which is the composition law of the maps $x \mapsto (1 + u)x + b$ in the coordinates $(u, b)$, $\Delta$ restricts to the polynomial ring $R[X_0, X_1]$: on polynomials it is an algebra map $\Delta_{\mathrm{pol}} \colon R[X_0, X_1] \to R[X_0, X_1] \otimes R[X_0, X_1]$ followed by the natural map into $R[[X]] \mathbin{\widehat\otimes} R[[X]]$. The map $\Delta_{\mathrm{pol}}$ is the unique matrix-coefficient coproduct for the matrix $\bigl(\begin{smallmatrix} 1 + X_0 & X_1 \\ 0 & 1 \end{smallmatrix}\bigr)$, in the sense of [the matrix-coefficient coproducts](#prop:matrix-coefficient-coproducts).
