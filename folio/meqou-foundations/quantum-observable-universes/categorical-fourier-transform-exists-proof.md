The exponent $i\xi$ of the Fourier kernel is the Laplace exponent $-s$ at $s = -i\xi$. Since $-i$ lies in the ring, this is a rescaling of the variable of a power series, and a rescaling respects sums and products.

**The two series agree.** The coefficient of $\xi^n$ in $\mathcal{L}[f](-i\xi)$ is $(-i)^n (-1)^n\, \mathrm{tr}(X^n f)/[n]_q! = i^n\, \mathrm{tr}(X^n f)/[n]_q!$. The trace is $R$-linear, so this is $\mathrm{tr}$ applied to $\frac{(iX)^n}{[n]_q!} f$, the coefficient of $\xi^n$ in $\exp_q(i\xi X)\, f$. The same computation with $m_n$ in place of $\mathrm{tr}(X^n f)$ gives $\mathcal{F}[m] = \sum_n i^n m_n \xi^n / [n]_q!$.

**The product.** The substitution $s \mapsto -i\xi$ is a ring homomorphism from $R[\![s]\!]$ to $R[\![\xi]\!]$. The Laplace transform [turns $\ast_q$ into the product](#prop:categorical-laplace-dual), so its composite with the substitution does too.

**The bijection.** From $i \cdot (-i) = 1$, the element $i$ is a unit, and so is each factor $i^n/[n]_q!$. Hence every power series determines, and comes from, exactly one sequence. $\square$
