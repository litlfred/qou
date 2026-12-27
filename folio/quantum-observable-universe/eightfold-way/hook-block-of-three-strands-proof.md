*Item 1.* The two matrices satisfy $\rho(\sigma_i)^2 = h\rho(\sigma_i) + 1$ and the braid relation, so they define a representation. In coordinates, write $x = x_\emptyset + x_0\sigma_0 + x_1\sigma_1 + x_{01}\sigma_0\sigma_1 + x_{10}\sigma_1\sigma_0 + x_{010}\sigma_0\sigma_1\sigma_0$. Using $qq^{-1} = 1$,
$$
\rho(x) = \begin{pmatrix}
x_\emptyset - q^{-1}x_0 + q x_1 - x_{10} & -x_0 + q^{-1}x_{01} - q x_{10} + x_{010} \\
-x_1 - q x_{01} + q^{-1}x_{10} + x_{010} & x_\emptyset + q x_0 - q^{-1}x_1 - x_{01}
\end{pmatrix}.
$$

*Item 2.* The element $e$ should collapse everything that $\rho$ does not see, because it is orthogonal to the trivial and the sign element. The formula that makes this visible is the one for the matrix coefficients of $\rho$: let $\beta(M)$ be the element whose coefficient at the basis element of a permutation $w$ is $\operatorname{tr}(M\rho(\sigma_{w^{-1}}))$, that is,
$$
\begin{aligned}
\beta(M) ={}& (M_{00} + M_{11}) + (-q^{-1}M_{00} - M_{10} + qM_{11})\,\sigma_0 + (qM_{00} - M_{01} - q^{-1}M_{11})\,\sigma_1 \\
&+ (-M_{00} + q^{-1}M_{01} - qM_{10})\,\sigma_0\sigma_1 + (-qM_{01} + q^{-1}M_{10} - M_{11})\,\sigma_1\sigma_0 + (M_{01} + M_{10})\,\sigma_0\sigma_1\sigma_0 .
\end{aligned}
$$
Multiplying $e$ by a normal form $x$ and comparing the six coefficients with those of $\beta(\rho(x))$ gives $e\,x = \beta(\rho(x))$. Putting $\beta(M)$ into the matrix of item 1 gives $[3]_q M$. With $x = 1$, $\rho(e) = \rho(\beta(1)) = [3]_q$.

*Item 3.* If $e\,x = [3]_q x$, then $x = [3]_q^{-1}\beta(\rho(x))$ by item 2, so $x$ is determined by $\rho(x)$. Conversely, given $M$, put $x = [3]_q^{-1}\beta(M)$. Then $\rho(x) = M$ by item 2, and $e\,x = \beta(\rho(x)) = \beta(M) = [3]_q x$. The solutions of $e\,x = [3]_q x$ are the elements of $eH_3$, because $e^2 = [3]_q e$ and $x = e\,([3]_q^{-1}x)$. Since $\rho$ is multiplicative, the bijection is one of algebras.

*Item 4.* Let $u = [2]_q^{-1}$. In the diagonal model the generators are
$$
D_0 = \begin{pmatrix} -q^{-1} & 0 \\ 0 & q \end{pmatrix}, \qquad
D_1 = \begin{pmatrix} q^2u & 1 \\ [3]_q u^2 & -q^{-2}u \end{pmatrix},
$$
which are the matrices of [the octet proof](#prf:baryon-octet-decomposition), since $q^2 u = q^3/(q^2+1)$. The matrix
$$
P = \begin{pmatrix} -[2]_q^2 & -[2]_q \\ 0 & [3]_q \end{pmatrix}
$$
satisfies $P\rho(\sigma_0) = D_0P$ and $P\rho(\sigma_1) = D_1P$, and its determinant is $-[2]_q^2[3]_q$. If $[3]_q$ is a unit, $P$ is invertible and the models are equivalent.

Conversely, let $P$ be any invertible matrix with these two properties. The lower left entry of $P\rho(\sigma_0) = D_0P$ gives $[2]_q P_{10} = 0$, so $P_{10} = 0$. The upper right entry of $P\rho(\sigma_1) = D_1P$ gives $P_{11} = -(q^{-1} + q^2u)P_{01} = -[3]_q u P_{01}$. Since $P$ is invertible and $P_{10} = 0$, the entry $P_{11}$ is a unit, and it is a multiple of $[3]_q$. So $[3]_q$ is a unit. The obstruction can be seen over a field: if $[3]_q = 0$, then $D_0$ and $D_1$ are both upper triangular, and the line they fix has $D_0$-eigenvalue $-q^{-1}$, while the line fixed by $\rho$ has $\rho(\sigma_0)$-eigenvalue $q$. $\square$
