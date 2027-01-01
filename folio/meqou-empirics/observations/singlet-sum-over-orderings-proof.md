A change of sign of $q$ and of both crossings leaves the singlet alone, and that settles the first item. The second item compares coefficients in the basis.

*Item 1.* Since $\theta(q) = -q$, also $\theta(q^{-1}) = -q^{-1}$. Define $\Theta : H \to H$ on the basis by $\Theta(r\,\sigma_w) = \theta(r)\,(-1)^{\ell(w)}\,\sigma_w$ and extend additively. Checking on the six basis elements gives $\Theta(\sigma_i z) = -\sigma_i\,\Theta(z)$ for all $z$. The same holds for $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, because $\theta(q - q^{-1}) = -(q - q^{-1})$. So $\Theta(\beta) = \pm\beta$ for every product $\beta$ of crossings and inverse crossings. The coefficient of $\sigma_w$ in $S$ is $(-q^{-1})^{\ell(w)}$, so $\Theta(S) = S$.

Apply $\Theta$ to $u\,S = 1 + \sum a_i \beta_i$. This gives $\theta(u)\,S = 1 + \sum \pm\theta(a_i)\,\beta_i$. Multiply the first equation by $\theta(u)$ and the second by $u$. The left sides agree, and comparing the coefficients of $1$ gives $\theta(u) = u$. If $u = q^n$ with $n$ odd, then $\theta(u) = -u$, so $2u = 0$ and $2 = 0$.

*Item 2, the signs.* Put $r = q - q^{-1}$. If $a = \sigma_0^{-1} = \sigma_0 - r$ and $b = \sigma_1$, then the coefficient of $1$ in $aba$ is $0$, and in $bab = \sigma_1\sigma_0\sigma_1 - r\,\sigma_1^2$ it is $-r$. So $aba = bab$ gives $r = 0$, against $q \neq q^{-1}$. The case $a = \sigma_0$, $b = \sigma_1^{-1}$ is the same with the roles exchanged.

*Item 2, positive crossings.* The coefficient of $1$ in $\sigma_0 T$ is $x$, and in $-q^{-1}T$ it is $-q^{-1}$. So $x = -q^{-1}$, and in the same way $y = -q^{-1}$. Then $T = S$.

*Item 2, negative crossings.* Write $z = xyx$ and let $s_w$ be the coefficient of $\sigma_w$ in $T$. The longest braid has $s = z$. Since both crossings act on $T$ by $-q^{-1}$, removing one letter multiplies the coefficient by $-q$. So the two words of length two have coefficient $-qz$, those of length one $q^2 z$, and the identity $-q^3 z$. Expanding $T$ in the basis gives $xy - rz = -qz$, so $xy = -q^{-1}z$. The coefficients of $\sigma_0$ and $\sigma_1$ then give $x = y = q^{-2}z$, and the coefficient of $1$ gives $1 = -q^{-3}z$. Hence $z = -q^3$ and $x = y = -q$. With these weights $T$ is the element $\bar S$ of the [three scalings](#meqou-standard-model:prop:three-scalings-of-the-singlet), and $\bar S = q^6 S$.

*Item 3.* The lengths in $S_3$ are $0, 1, 1, 2, 2, 3$, and $(1 + x^2)(1 + x^2 + x^4) = 1 + 2x^2 + 2x^4 + x^6$. $\square$
