The whole proposition rests on one fact: $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$ are algebra maps to the commutative ring $R$, so they are multiplicative. A word's value is then the product of its letters' values, and the product $\chi_{\mathrm{sym}}\chi_{\mathrm{alt}}$ of a word is the product of one quadratic $f(d)$ per letter. The rest is understanding that quadratic.

*The two characters.* In a one-dimensional representation each $T_g$ goes to a root of $(x - q^2)(x + 1)$. $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$ are the two one-dimensional representations that send every $T_g$ to the same root, $q^2$ or $-1$ (for $\mathbf{H}_n(q)$ these are the only ones, since all generators are conjugate); the braid relations of a symmetric Coxeter matrix then hold automatically, since both sides are the same power of one scalar. The root $q^2$ gives the index character, under which $\sigma_g = q^{-1}T_g \mapsto q$; the root $-1$ gives the sign character, under which $\sigma_g \mapsto -q^{-1}$. Both are obtained from the universal property of $\mathbf{H}$. Expanding $(T_g - q^2)(T_g + 1) = 0$ as $T_g^2 = (q^2 - 1)T_g + q^2$ and multiplying by $q^{-2}$ gives $\sigma_g^2 = (q - q^{-1})\sigma_g + 1$: the two values $q$ and $-q^{-1}$ are the roots of $x^2 - H_A x - 1$, with product $-1$ and sum $H_A$.

*Per-factor product and multiplicativity.* Since both characters fix scalars, $\chi_{\mathrm{sym}}(\sigma + d) = q + d$ and $\chi_{\mathrm{alt}}(\sigma + d) = -q^{-1} + d$, and

$$
(q + d)(-q^{-1} + d) = d^2 + d(q - q^{-1}) - 1 = f(d),
$$

using $q\cdot q^{-1} = 1$. The constant term $-1$ is the product of the two roots, and the linear coefficient $H_A$ is their sum. For a word, each character turns the product of letters into the product of their values; multiplying the two products and regrouping letter by letter (the target is commutative) gives $\prod_k f(d_k)$. The formal proof does this by induction on the word.

*Stationarity.* Completing the square in $d$ gives $4f(d) = (2d + H_A)^2 - H_A^2 - 4$, with no division. So $f$ depends on $d$ only through $(2d + H_A)^2$, which vanishes at the $ud$ value, halfway between $d = 0$ (the letter $\sigma$) and $d = -H_A$ (the letter $\sigma^{-1} = \sigma - H_A$, by the quadratic relation).

*Closed form.* The symmetry $d \leftrightarrow -H_A - d$ of the square explains why $\sigma$ and $\sigma^{-1}$ give the same factor: $f(0) = f(-H_A) = -1$. At the $ud$ value, stationarity gives $4f(d) = -(4 + H_A^2)$. Going through the word one letter at a time, a $\sigma$ or $\sigma^{-1}$ letter multiplies both sides by $-1$, a $ud$ letter multiplies the left side by $4f(d)$ and the right side by $-(4 + H_A^2)$, and a letter of $P$ multiplies both sides by $f(d)$. This induction is the closed form; the factor $4^{n_{ud}}$ is what keeps it free of division. When $2$ is a unit, multiplying the closed form by $(2^{-1})^{2n_{ud}}$ turns $4^{n_{ud}}$ into $1$ and $(4 + H_A^2)^{n_{ud}}$ into $(1 + H_A^2/4)^{n_{ud}}$, since $4\cdot(2^{-1})^2 = 1$; this is the second displayed form.

*Colour-blind corollary.* If the letters of $P$ also sit at the $ud$ value, each contributes $-(4 + H_A^2)$ after multiplication by $4$, just as a $ud$ letter does, and every letter contributes a sign, so the product collapses to $(-1)^{\#\beta}(4 + H_A^2)^{n_{ud} + |P|}$. $\square$
