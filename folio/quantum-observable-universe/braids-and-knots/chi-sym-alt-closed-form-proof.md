The whole proposition rests on one fact: $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$ are one-dimensional, so they are multiplicative. A word's value is then the product of its letters' values, and the product $\chi_{\mathrm{sym}}\chi_{\mathrm{alt}}$ of a word is the product of one quadratic $f(d)$ per letter. The rest is understanding that quadratic.

*The two characters.* The quadratic relation $\sigma^2 = H_A\sigma + 1$ says that any one-dimensional representation sends $\sigma$ to a root of $x^2 - H_A x - 1$. The roots are $q$ and $-q^{-1}$, giving $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$. Their product is $-1$ and their sum is $H_A$, and both facts show up below.

*Per-factor product.* For a letter $\sigma + d$,

$$
(q + d)(-q^{-1} + d) = d^2 + d(q - q^{-1}) - 1 = d^2 + dH_A - 1 = f(d).
$$

The constant term $-1$ is the product of the two roots, and the linear coefficient $H_A$ is their sum.

*Stationarity.* Completing the square in $d$ gives $4f(d) = (2d + H_A)^2 - H_A^2 - 4$, with no division. So $f$ depends on $d$ only through $(2d + H_A)^2$. Its stationary point is $d = -H_A/2$, halfway between $d = 0$ (the letter $\sigma$) and $d = -H_A$ (the letter $\sigma^{-1} = \sigma - H_A$, by the quadratic relation). Near that point a change in $d$ moves $f$ only at second order.

*Closed form.* The symmetry $d \leftrightarrow -H_A - d$ of the square explains why $\sigma$ and $\sigma^{-1}$ give the same factor: $f(0) = f(-H_A) = -1$. The midpoint gives $f(-H_A/2) = -(1 + H_A^2/4)$. Multiplying one factor per letter, the three named classes contribute $(-1)^{n_\sigma + n_{\sigma^{-1}} + n_{ud}}(1 + H_A^2/4)^{n_{ud}}$ and the remaining letters contribute $\prod_{d \in P} f(d)$.

*Specialisation and corollary.* The atomic-word statement substitutes that word's letter counts. If every letter of $P$ also sits at the midpoint, it contributes the same factor $-(1 + H_A^2/4)$, and the product collapses to $(-1)^{\#\beta}(1 + H_A^2/4)^{n_{ud} + |P|}$. $\square$
