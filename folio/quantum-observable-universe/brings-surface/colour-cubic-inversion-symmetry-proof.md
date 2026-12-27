*Item 1.* For a cubic with leading coefficient $a_3$ and roots $r_1, r_2, r_3$ the discriminant is $a_3^4 \prod_{i<j}(r_i - r_j)^2$. Passing to $\mu P(\alpha X + \beta)$ multiplies the leading coefficient by $\mu\alpha^3$ and divides the three root differences by $\alpha$. The total factor is $\mu^4 \alpha^{12} \alpha^{-6} = \mu^4 \alpha^6$, and the shift $\beta$ drops out of the differences. Both sides are integer polynomials in $\mu, \alpha, \beta$ and the coefficients of $P$, so the identity holds over every commutative ring, with no root and no inverse needed.

*Item 2.* Insert the coefficients of $F_z$ in the discriminant and collect powers of $z$.

*Item 3.* The coefficient of $X^k$ in $F_z$ is $1 + z + \cdots + z^{3-k}$, a palindromic polynomial of degree $3 - k$. In $z^3 F_{z^{-1}}(X/z)$ the coefficient of $X^k$ is $z^{3-k}(1 + z^{-1} + \cdots + z^{-(3-k)})$, which is the same polynomial. Item 1 with $\mu = z^3$, $\alpha = z^{-1}$ and $\beta = 0$ then gives $\operatorname{disc}(F_z) = z^{12} z^{-6} \operatorname{disc}(F_{z^{-1}})$, which is the second identity.

*Item 4.* Since $D$ is palindromic, $z^{-3}D(z) = 16(z^3 + z^{-3}) + 24(z^2 + z^{-2}) + 35(z + z^{-1}) + 50$. Substituting $z^2 + z^{-2} = w^2 - 2$ and $z^3 + z^{-3} = w^3 - 3w$ gives $16w^3 + 24w^2 + (35 - 48)w + (50 - 48)$.
