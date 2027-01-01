Let $R$ be a commutative ring, let $q \in R$ be a unit and let $c \in R$. Let $\mathcal{U}_{q,c}$ be the $R$-algebra presented by generators $E, F, K, K^{-1}$ and the relations
$$
  K K^{-1} = K^{-1} K = 1, \qquad K E = q^2 E K, \qquad K F = q^{-2} F K, \qquad E F - F E = c\,(K - K^{-1}).
$$
When $q - q^{-1}$ is a unit and $c = (q - q^{-1})^{-1}$, this is $\mathcal{U}_q(\mathfrak{su}(2))$ as presented in [existence of the $q$-Casimir](#prop:q-casimir-exists).

1. For every $c$, the algebra maps given on generators by
$$
  \Delta E = E \otimes K + 1 \otimes E, \qquad \Delta F = F \otimes 1 + K^{-1} \otimes F, \qquad \Delta K^{\pm 1} = K^{\pm 1} \otimes K^{\pm 1},
$$
$$
  \varepsilon(E) = \varepsilon(F) = 0, \qquad \varepsilon(K^{\pm 1}) = 1
$$
are well defined and make $\mathcal{U}_{q,c}$ a bialgebra over $R$.
2. Let $M$ be the $4 \times 4$ array over $\mathcal{U}_{q,c}$ that is block diagonal with blocks $\bigl(\begin{smallmatrix} 1 & E \\ 0 & K \end{smallmatrix}\bigr)$ and $\bigl(\begin{smallmatrix} K^{-1} & F \\ 0 & 1 \end{smallmatrix}\bigr)$. Then $\Delta$ is the only algebra map $\Delta' \colon \mathcal{U}_{q,c} \to \mathcal{U}_{q,c} \otimes_R \mathcal{U}_{q,c}$ with $\Delta'(M_{ij}) = \sum_k M_{ik} \otimes M_{kj}$ for all $i, j$.

So the coproduct of $\mathcal{U}_q(\mathfrak{su}(2))$ is a comultiplicative generator-array coproduct, the same construction that gives the coproduct of an endomorphism bialgebra, and it is the only one for this array.
