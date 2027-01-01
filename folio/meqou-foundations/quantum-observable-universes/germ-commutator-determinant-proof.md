*The criterion.* The commutator is bilinear and antisymmetric, and scalars commute with everything. Expanding $[a_1 T_1 + b_1 T_2 + c_1,\, a_2 T_1 + b_2 T_2 + c_2]$ leaves only the two mixed terms, $a_1 b_2\,[T_1, T_2]$ and $b_1 a_2\,[T_2, T_1]$, and the factor $h^2$ comes from the two directions. It remains to see that $[T_1, T_2]$ is not zero, and not killed by a non-zero scalar. For this it is enough to look in one representation. In the two-dimensional one,
$$
  T_1 \mapsto \begin{pmatrix} q & 0 \\ 1 & -q^{-1} \end{pmatrix},
  \qquad
  T_2 \mapsto \begin{pmatrix} -q^{-1} & 1 \\ 0 & q \end{pmatrix},
  \qquad
  [T_1, T_2] \mapsto \begin{pmatrix} -1 & q + q^{-1} \\ -(q + q^{-1}) & 1 \end{pmatrix},
$$
and the last matrix has the entry $-1$. In an integral domain $h^2(a_1 b_2 - a_2 b_1)$ is zero only if $a_1 b_2 = a_2 b_1$, because $h \neq 0$.

*The commuting pair.* Write $x = T_2 T_1^2 T_2$, the pure braid in which the third strand goes once around the other two. A crossing of the first two strands can be slid through that loop, so $T_1$ commutes with $x$. In letters, the braid relation used twice gives
$$
  T_1 \cdot T_2 T_1 T_1 T_2 = (T_1 T_2 T_1)\,T_1 T_2 = T_2 T_1 (T_2 T_1 T_2) = T_2 T_1 T_1 T_2 \cdot T_1 .
$$
Hence $T_1^2$ commutes with $x$.

*They are independent.* In the representation above the first columns of $T_1^2$ and $x$ are $(q^2,\, h)$ and $(q^{-2},\, -h)$. If $r\,T_1^2 + s\,x = 0$, the second entries give $(r - s)h = 0$, so $r = s$, and the first entries give $r(q^2 + q^{-2}) = 0$, so $r = 0$. $\square$
