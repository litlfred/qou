*Let $\mathfrak{H}$ be a knot composite with braid word $\beta_{\mathfrak{H}} \in B_n$. The categorical mass $\mathfrak{m}_{\mathfrak{H}}$ ([mass identity](#def:mass-identity)) is conjectured to equal the total Gröbner--Shirshov reduction cost of threading the :refterm[photon]{#photon} strand $\gamma$ through the :refterm[hadron]{#hadron} braid:*

$$
  \mathfrak{m}_{\mathfrak{H}}
  =  (q - 1)^2 \sum_{\text{Hecke steps}}
  |c_w| \cdot |q - q^{-1}|.
$$

*The sum runs over all Hecke reductions $\sigma_i^2 \to (q - q^{-1})\sigma_i + 1$ required to move the photon strand from above $\beta_{\mathfrak{H}}$ to below $\beta_{\mathfrak{H}}$ in the augmented braid $\gamma \otimes \beta_{\mathfrak{H}} \in B_{n+1}$. The values $c_w$ denote the coefficients at each step.*

The Gröbner–Shirshov normal form of the augmented braid is unique, but the coefficients met along a reduction path are data of the path: the intermediate coefficients $c_w$ depend on the order in which the rewrites $\sigma_i^2 \to (q - q^{-1})\sigma_i + 1$ and the braid moves are applied, and it is not shown that $\sum |c_w|$ does not. The statement is therefore made for a fixed reduction order, and part of the conjecture is that the sum does not depend on which order is fixed. The Lean carrier states the identity as a hypothesis and does not compute the sum from the braid word.
