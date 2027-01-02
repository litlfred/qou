Let $R$ be an integral domain, $q \in R$ a unit with $q^2 \neq 1$, and $h = q - q^{-1}$. Let $T_1, T_2$ be the generators of the three-strand Hecke algebra $H_3(R, q)$.

1. *Criterion.* Let two :refterm[probe increments]{#probe-increment} at a point have directions $w_i = h(a_i T_1 + b_i T_2 + c_i)$ with $a_i, b_i, c_i \in R$, for $i = 1, 2$. Their [$q$-curvature](#prop:germ-commutator-q-curvature) is
$$
  F_q = [w_1, w_2] = h^2\,(a_1 b_2 - a_2 b_1)\,[T_1, T_2],
  \qquad [T_1, T_2] \neq 0 .
$$
So the $q$-curvature is non-zero exactly when $a_1 b_2 \neq a_2 b_1$.
2. *Independence is not enough.* The elements $T_1^2$ and $T_2 T_1^2 T_2$ commute for every $q$. If also $q^2 + q^{-2} \neq 0$, they are linearly independent. Two observations with these directions, each multiplied by $h$, agree.
3. *Electromagnetic observation.* Let the directions be $h w_1$ and $h w_2$ with $w_1, w_2$ in the probe space $W_1 = \mathrm{span}_R\{T_1,\, T_2,\, T_1 T_2^{-1}\}$ ([the photon probe](#rem:observation-photon-probe)). Then $[w_1, w_2] = 0$ if and only if $w_1$ and $w_2$ are linearly dependent. So two linearly independent electromagnetic directions always have non-zero $q$-curvature.

Item 1 is the case of probes that are combinations of single crossings of neighbouring strands. Item 2 shows that a larger probe space can contain independent directions along which two observers at the same point do agree, although they share strands. Item 3 shows that the probe space of the photon contains none. The scalar parts play no role in any item: they are central, so they do not change a commutator. Without them the two directions of item 2 are multiples of $T_1$ and of $T_1 T_2 T_1 + T_2$, which are again independent and commute.
