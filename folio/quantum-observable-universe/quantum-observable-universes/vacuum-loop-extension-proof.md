Everything follows from the single relation $q^2 + \delta q + 1 = 0$. Rewriting it as $q(-q - \delta) = 1$ shows that $q$ is a unit with the stated inverse, and $\delta = -(q + q^{-1})$ is the same equation divided by $q$. The polynomial $X^2 + \delta X + 1$ is monic of degree $2$, so the quotient is free on $1, q$: dividing any polynomial by it leaves a remainder $c_0 + c_1 X$, which gives every element of $S$ as $c_0 + c_1 q$, and the pair $c_0, c_1$ is unique because a non-zero polynomial of degree at most $1$ is never a multiple of a monic polynomial of degree $2$.

The mirror exists because $q^{-1}$ is another root of the same polynomial: $(q^{-1})^2 + \delta q^{-1} + 1 = q^{-2}(1 + \delta q + q^2) = 0$. So $X \mapsto q^{-1}$ defines an algebra map $S \to S$; applied twice it sends $q$ to $(q^{-1})^{-1} = q$, so it is an involution.

For $h = 2q + \delta$, expanding $h^2 = 4q^2 + 4\delta q + \delta^2$ and substituting $q^2 = -\delta q - 1$ leaves $\delta^2 - 4$. The mirror sends $h$ to $2q^{-1} + \delta = -2q - \delta = -h$. Since $h = 2q + \delta$, the element $q$ is an $R$-combination of $1$ and $h$ exactly when $2$ can be divided out; conversely, comparing coefficients in the basis $1, q$ shows that $q = a + bh$ forces $2b = 1$.

The identity $h = (q+1)(1 - q^{-1})$ expands to $q - q^{-1} + 1 - 1$. The mirror sends $1 - q^{-1}$ to $1 - q$, and $1 - q = -q\,(1 - q^{-1})$.

For the idempotent, $e^2 = (r^2 + 2rh + h^2)/(4r^2)$, and $h^2 = \delta^2 - 4 = r^2$ turns the numerator into $2r(r + h)$, so $e^2 = e$. The mirror sends $r + h$ to $r - h$, and $(r - h)/(2r) = 1 - e$.

Finally, with $A^2 = -q$, the element $-A q^{-1}$ is an inverse of $A$ because $A \cdot (-A q^{-1}) = q q^{-1} = 1$. Then $A^{-2} = A^2 q^{-2} = -q^{-1}$, so $-A^2 - A^{-2} = q + q^{-1} = -\delta$. The polynomial $X^2 + q$ is again monic of degree $2$, now over $S$, so the same division argument makes $S[A]/(A^2 + q)$ free over $S$ on $1, A$: this is the one quadratic step. It needs $S$ nontrivial, which holds because $1$ and $0$ have different coordinates $(1, 0)$ and $(0, 0)$ over the nontrivial ring $R$.

The Lean theorem `vacuum_loop_extension` states the seven items together. The identities are ring identities, checked in Lean (mostly by `linear_combination` from the defining relation; the basis comes from division with remainder by a monic quadratic, stated as existence and uniqueness of the coordinates); no step uses an ordering, a square root in $\mathbb{R}$, or a measured value.
