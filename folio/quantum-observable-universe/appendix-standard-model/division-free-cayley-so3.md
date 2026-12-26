*Let $R$ be a strictly ordered commutative ring, $a, b, c \in R$, $A = \begin{pmatrix} 0 & a & b \\ -a & 0 & c \\ -b & -c & 0 \end{pmatrix}$ and $D = 1 + a^2 + b^2 + c^2$. Put*

$$
C = \begin{pmatrix}
1 - a^2 - b^2 + c^2 & -2(a + bc) & 2(ac - b) \\
2(a - bc) & 1 - a^2 + b^2 - c^2 & -2(c + ab) \\
2(ac + b) & 2(c - ab) & 1 + a^2 - b^2 - c^2
\end{pmatrix}.
$$

*Then $D \ge 1$, $(I + A)\,C = D\,(I - A)$, $C^{\mathsf T} C = D^2 I$ and $\det C = D^3$.*

As a consequence, since $\det(I \pm A) = D$, wherever $D$ is invertible $C/D = (I - A)(I + A)^{-1}$ lies in $SO(3)$. This is Cayley's parametrisation of the rotation group, here with no division: the complex tridiagonal analogue is [the nearest-neighbour Cayley theorem](#thm:nearest-neighbor-complex-cayley-su3).
