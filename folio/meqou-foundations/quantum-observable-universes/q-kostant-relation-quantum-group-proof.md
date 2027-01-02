The idea is that $\partial$ is a difference quotient of the weight $K^{-1}$. A law for $\partial$ is therefore a law for $K^{-1}$ in disguise, and becomes visible after multiplying by $q_2 - q_2^{-1}$.

*Item 1.* By definition $k = 1 - (1 - K^{-1}) = K^{-1}$. The weight laws give $K^{-1} E = q_2^{-2} E K^{-1}$ and $F K^{-1} = q_2^{-2} K^{-1} F$, hence

$$
  K^{-1} e = q_2^{-2}\, e K^{-1}, \qquad f K^{-1} = q_2^{-2}\, K^{-1} f .
$$

Multiply the first law $\partial e = q_2^{-1} e + q_2^{-2} e \partial$ by $q_2 - q_2^{-1}$. Its left side becomes $e - K^{-1} e$, and its right side becomes $(1 - q_2^{-2})\, e + q_2^{-2} (e - e K^{-1}) = e - q_2^{-2} e K^{-1}$. These agree, and multiplication by $q_2 - q_2^{-1}$ is injective, so the law holds. The second law follows in the same way from the equation for $f$.

*Item 2.* Moving $F$ to the left of $K^{-1}$ costs a factor $q_2^2$: $K^{-1} F = q_2^2 F K^{-1}$. The two products are therefore

$$
  q_2^{-1} ef = 4\, q_2^{-2}\, E K^{-1} F = 4\, EF K^{-1}, \qquad q_2\, fe = 4\, FE K^{-1} .
$$

The unequal factors $q_2^{-1}$ and $q_2$ in the third relation are exactly what makes both products carry the same weight. Its left side is thus $4 (EF - FE) K^{-1}$. For the right side,

$$
  (q_2 - q_2^{-1})\,\partial\,(1 + k) = (1 - K^{-1})(1 + K^{-1}) = 1 - K^{-2} .
$$

If the commutator is that of the quantum group, then $(q_2 - q_2^{-1})(EF - FE) K^{-1} = (K - K^{-1}) K^{-1} = 1 - K^{-2}$, and cancelling $q_2 - q_2^{-1}$ gives the third relation. Conversely, the third relation gives $(EF - FE) K^{-1} = \partial (1 + k)$ after cancelling $4$. Multiplying by $q_2 - q_2^{-1}$ and then by $K$ on the right gives $(q_2 - q_2^{-1})(EF - FE) = (1 - K^{-2}) K = K - K^{-1}$.
