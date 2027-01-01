Let $R$ be an integral domain, $q \in R$ a unit with $q^2 \neq 1$, and $h = q - q^{-1}$. Let $T_1, T_2$ be the generators of the three-strand Hecke algebra $H_3(R, q)$.

1. *Criterion.* Let two :refterm[observations]{#observation} at a point have directions $w_i = h(a_i T_1 + b_i T_2 + c_i)$ with $a_i, b_i, c_i \in R$, for $i = 1, 2$. Their [$q$-curvature](#prop:germ-commutator-q-curvature) is
$$
  F_q = [w_1, w_2] = h^2\,(a_1 b_2 - a_2 b_1)\,[T_1, T_2],
  \qquad [T_1, T_2] \neq 0 .
$$
So the observations disagree exactly when $a_1 b_2 \neq a_2 b_1$.
2. *Independence is not enough.* The elements $T_1^2$ and $T_2 T_1^2 T_2$ commute for every $q$. If also $q^2 + q^{-2} \neq 0$, they are linearly independent. Two observations with these directions, each multiplied by $h$, agree.

Item 1 is the case of probes that are single crossings of neighbouring strands. Item 2 shows that a larger probe space contains independent directions along which two observers at the same point do agree, although they share strands. The scalar parts play no role in either item: they are central, so they do not change a commutator. Without them the two directions of item 2 are multiples of $T_1$ and of $T_1 T_2 T_1 + T_2$, which are again independent and commute.
