*The criterion.* The commutator is bilinear and antisymmetric, and scalars commute with everything. Expanding $[a_1 T_1 + b_1 T_2 + c_1,\, a_2 T_1 + b_2 T_2 + c_2]$ leaves only the two mixed terms, $a_1 b_2\,[T_1, T_2]$ and $b_1 a_2\,[T_2, T_1]$, and the factor $h^2$ comes from the two directions. It remains to see that $[T_1, T_2]$ is not zero, and not killed by a non-zero scalar. For this it is enough to look in one representation. On the free module with generators $x, y$ put
$$
  T_1 x = q\,x + y, \quad T_1 y = -q^{-1} y,
  \qquad
  T_2 x = -q^{-1} x, \quad T_2 y = x + q\,y .
$$
Both maps satisfy $T^2 = hT + 1$, and together they satisfy the braid relation, so by the presentation of $H_3(R, q)$ they define a representation. In it
$$
  [T_1, T_2]\,x = -x - (q + q^{-1})\,y ,
$$
and the coefficient of $x$ is $-1$, so no scalar except $0$ kills $[T_1, T_2]$. In an integral domain $h^2(a_1 b_2 - a_2 b_1)$ is zero only if $a_1 b_2 = a_2 b_1$, because $h \neq 0$.

*The commuting pair.* Write $P = T_2 T_1^2 T_2$, the pure braid in which the third strand goes once around the other two. A crossing of the first two strands can be slid through that loop, so $T_1$ commutes with $P$. In letters, the braid relation used twice gives
$$
  T_1 \cdot T_2 T_1 T_1 T_2 = (T_1 T_2 T_1)\,T_1 T_2 = T_2 T_1 (T_2 T_1 T_2) = T_2 T_1 T_1 T_2 \cdot T_1 .
$$
Hence $T_1^2$ commutes with $P$.

*They are independent.* In the representation above $T_1^2\,x = q^2 x + h\,y$ and $P\,x = q^{-2} x - h\,y$. If $r\,T_1^2 + s\,P = 0$, the coefficients of $y$ give $(r - s)h = 0$, so $r = s$, and those of $x$ give $r(q^2 + q^{-2}) = 0$, so $r = 0$. $\square$
