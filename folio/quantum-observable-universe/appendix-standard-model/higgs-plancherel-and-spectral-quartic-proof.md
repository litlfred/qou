All four clauses hold directly in the commutative ring $R$ without field inversion or matrix coordinates, using only $q q^{-1} = 1$.

For part (1), expanding $(q - q^{-1})^2$ in $R$ and substituting $q q^{-1} = 1$ gives
$$
(q - q^{-1})^2 = q^2 - 2 q q^{-1} + q^{-2} = (q^2 + 1 + q^{-2}) - 3 = [3]_q - 3.
$$
Similarly, expanding $[2]_q^2 = (q + q^{-1})^2$ yields $q^2 + 2 q q^{-1} + q^{-2} = (q^2 + 1 + q^{-2}) + 1 = [3]_q + 1$, and commutativity of addition in $R$ gives $[3]_{q^{-1}} = q^{-2} + 1 + q^2 = [3]_q$. Substituting $[2]_q^2 = [3]_q + 1$ and $[3]_q = 3 + (q - q^{-1})^2$ into the three-strand Hecke sums yields
$$
1^2 + [2]_q^2 + 1^2 = [3]_q + 3 = 6 + (q - q^{-1})^2, \qquad 2^2 + [2]_q^2 + 2^2 = [3]_q + 9 = 12 + (q - q^{-1})^2,
$$
and doubling $[3]_q - 3 = (q - q^{-1})^2$ immediately gives $2[3]_q - 6 = 2(q - q^{-1})^2$.

For part (2), for any $y_2 \in R$ we have $\mathrm{Tr}_2 = 3 y_2$ and $\mathrm{Tr}_4 = 3 y_2^2$, whence $\mathrm{Tr}_2^2 = (3 y_2)^2 = 9 y_2^2 = 3(3 y_2^2) = 3\,\mathrm{Tr}_4$.

For part (3), let $a := y_t^2$, $b := y_b^2$, and $c := y_\tau^2$ in $R$. Expanding the left-hand side gives
$$
7(3 a^2 + 3 b^2 + c^2) - (3 a + 3 b + c)^2 = (21 a^2 + 21 b^2 + 7 c^2) - (9 a^2 + 9 b^2 + c^2 + 18 a b + 6 a c + 6 b c) = 12 a^2 + 12 b^2 + 6 c^2 - 18 a b - 6 a c - 6 b c.
$$
Expanding the right-hand side gives
$$
9(a - b)^2 + 3(a - c)^2 + 3(b - c)^2 = 9(a^2 - 2 a b + b^2) + 3(a^2 - 2 a c + c^2) + 3(b^2 - 2 b c + c^2) = 12 a^2 + 12 b^2 + 6 c^2 - 18 a b - 6 a c - 6 b c,
$$
which agrees term by term in $R$.

For part (4), writing $[3]_q = 3 + (q - q^{-1})^2$ from part (1) and expanding the square in $R$ yields
$$
[3]_q^2 - 9 = \Bigl(3 + (q - q^{-1})^2\Bigr)^2 - 9 = 6(q - q^{-1})^2 + (q - q^{-1})^4 = (q - q^{-1})^2 \Bigl(6 + (q - q^{-1})^2\Bigr).
$$
Finally, whenever $m_H, v, (2\lambda) \in R$ satisfy $6 m_H = [3]_q v$ and $m_H^2 = (2\lambda) v^2$, commutativity and associativity of multiplication in $R$ give
$$
36\,(2\lambda)\,v^2 = 36\bigl((2\lambda) v^2\bigr) = 36 m_H^2 = (6 m_H)^2 = \bigl([3]_q v\bigr)^2 = [3]_q^2\,v^2.
$$
