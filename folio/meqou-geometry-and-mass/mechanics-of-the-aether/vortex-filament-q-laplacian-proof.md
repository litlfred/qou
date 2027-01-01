A dilation acts on a monomial by a scalar, so every mode $z^n$ is an eigenvector of both $D_q$ and $D_{q^{-1}}$. The defining relation then forces $E_q$ to act on $z^n$ by the difference of the two dilation eigenvalues divided by $q - q^{-1}$, and that quotient is the $q$-integer; squaring the operator squares the scalar, which removes the sign of $n$.

**Dilations on the modes.** $D_q$ substitutes the unit $qz$ for $z$, so it is the ring endomorphism of $R[z, z^{-1}]$ that fixes $R$ and sends $z \mapsto qz$, $z^{-1} \mapsto q^{-1} z^{-1}$. On the modes, $D_q z^{k} = q^{k} z^{k}$ and $D_q z^{-k} = q^{-k} z^{-k}$, and likewise for $D_{q^{-1}}$ with $q$ and $q^{-1}$ exchanged.

**The cleared difference is the $q$-integer.** For $k \geq 0$,

$$
  q^k - q^{-k} = (q - q^{-1})\bigl(q^{k-1} + q^{k-3} + \cdots + q^{-(k-1)}\bigr) = (q - q^{-1})\,[k]_q ,
$$

the factorisation $a^k - b^k = (a - b)\sum_{i<k} a^i b^{k-1-i}$ at $a = q$, $b = q^{-1}$: multiplying out, each term of $q\,[k]_q$ except the top one $q^k$ cancels against a term of $q^{-1}[k]_q$, leaving $q^k - q^{-k}$. On $z^{-k}$ the two dilation eigenvalues come in the other order, so $D_q z^{-k} - D_{q^{-1}} z^{-k} = -(q - q^{-1})[k]_q\, z^{-k}$. No division is used: the identity holds in any commutative ring.

**Existence (item 1).** Define $E_q$ mode by mode, $z^{\pm k} \mapsto \pm [k]_q\, z^{\pm k}$, and extend linearly. The previous step is exactly the relation $(q - q^{-1}) E_q = D_q - D_{q^{-1}}$ on each monomial $a z^n$ (both dilations fix the coefficient $a$), and both sides are additive, so the relation holds on all of $R[z, z^{-1}]$.

**Every $q$-Euler operator acts by $\pm[k]_q$ (item 2).** Now let $E_q$ be any operator satisfying the relation. Applied to $z^k$, the relation and the previous step give $(q - q^{-1})\, E_q z^k = (q - q^{-1})\,[k]_q\, z^k$. Comparing the coefficient of each power of $z$, $(q - q^{-1})$ times the difference of the two coefficients is $0$, and since $q - q^{-1}$ is not a zero divisor the difference is $0$: $E_q z^k = [k]_q z^k$. The same argument gives $E_q z^{-k} = -[k]_q z^{-k}$. The hypothesis is needed: at $q = \pm 1$ the relation reads $0 = 0$ and constrains nothing.

**Squaring.** Since $E_q$ is linear and $z^{\pm k}$ is an eigenvector with eigenvalue $\pm[k]_q$, applying it twice multiplies by $(\pm[k]_q)^2 = [k]_q^2$, and the factor $\hbar_q / L_q^2$ multiplies the result: $\Delta_q z^{\pm k} = [k]_q^2\, (\hbar_q/L_q^2)\, z^{\pm k}$.

**Discreteness (item 3).** If $q > 1$ then $0 < q^{-1} < 1$, so $q^k$ strictly increases with $k$ and $q^{-k}$ decreases; their difference $(q - q^{-1})[k]_q$ therefore strictly increases, and since $q - q^{-1} > 0$, so does $[k]_q$, starting from $[0]_q = 0$. The values $[k]_q$ are thus distinct and non-negative, and squaring is injective on non-negative elements, so the $[k]_q^2$ are distinct.
