*Let $R$ be a commutative ring, $q_2 \in R$ a unit, and $A$ an $R$-algebra in which multiplication by $q_2 - q_2^{-1}$ and by $4$ is injective. Let $E, F, K, K^{-1} \in A$ satisfy the weight laws of [the quantum group](#def:quantum-su2) at $q = q_2$,*

$$
  K K^{-1} = K^{-1} K = 1, \qquad K E = q_2^2\, E K, \qquad K F = q_2^{-2}\, F K ,
$$

*and let $\partial \in A$ satisfy $(q_2 - q_2^{-1})\,\partial = 1 - K^{-1}$. Put*

$$
  e = 2\, E K^{-1}, \qquad f = 2\, q_2^{-1} F .
$$

1. ***(The calculus.)*** *The elements $\partial, e, f$ satisfy the two laws of [the three-dimensional calculus](#thm:woronowicz-3d-kostant-quillen-bismut-spinor), and their weight $k = 1 - (q_2 - q_2^{-1})\,\partial$ is $K^{-1}$.*

2. ***(The third relation.)*** *The relation*

$$
  q_2^{-1} ef - q_2\, fe = 4\,\partial\,(1 + k)
$$

*holds if and only if*

$$
  (q_2 - q_2^{-1})\,(EF - FE) = K - K^{-1} .
$$

Here $E$ and $F$ are the generators of the quantum group, not the spin strand. The last equation is its remaining relation. So every representation of the quantum group in which $\partial$ exists satisfies the third relation, and [the square of the $q$-Kostant operator](#prop:q-kostant-square-casimir) is one plus a Casimir times the total weight for it, without a further hypothesis. Over $\mathbb{C}$ with $q_2 \neq \pm 1$, the operator $\partial = (1 - K^{-1})/(q_2 - q_2^{-1})$ always exists. The weight laws alone are not enough: they hold for $E = F = 0$ and any invertible $K$, while the third relation then requires $K^2 = 1$.

*Example.* On the two-dimensional representation, $K$ is diagonal with entries $q_2, q_2^{-1}$, and $EF$ and $FE$ are the projections to the first and the second state. The diagonal entries of $(q_2 - q_2^{-1})\,\partial$ are $1 - q_2^{-1}$ and $1 - q_2$. The left side of the third relation has entries $4 q_2^{-1}$ and $-4 q_2$. The right side has the entries $4(1 - q_2^{-2})/(q_2 - q_2^{-1})$ and $4(1 - q_2^2)/(q_2 - q_2^{-1})$, which are the same.
