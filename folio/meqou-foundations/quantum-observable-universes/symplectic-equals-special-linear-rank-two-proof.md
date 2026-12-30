In rank two every alternating bilinear form is a multiple of $\omega$, so transporting $\omega$ by $A$ can only rescale it, and the point is to find the factor.

*Item 1.* The form $\omega(u, v)$ is the determinant of the matrix with columns $u, v$. The matrix with columns $Au, Av$ is $A$ times it, so $\omega(Au, Av) = \det(A)\,\omega(u, v)$. The left side of the first identity is alternating in $u, v$, hence equal to $c\,\omega(u, v)$. On the standard basis it is $\omega(Ae_1, e_2) + \omega(e_1, Ae_2) = a_{11} + a_{22}$, so $c = \operatorname{tr}A$.

*Item 2.* If $\operatorname{tr}A = 0$ the first form vanishes for all $u, v$. Conversely, put $u = e_1$ and $v = e_2$, where $\omega = 1$. The same two steps with $\det A$ give the group statement.

*Item 3.* The commutator $HA - AH$ has diagonal entries $0$ and off-diagonal entries $2a_{12}$ and $-2a_{21}$. If it vanishes, the hypothesis on $2$ gives $a_{12} = a_{21} = 0$, and tracelessness gives $a_{22} = -a_{11}$, so $A = a_{11}H$. The converse is clear.
