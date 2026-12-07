The characters $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$ are the two one-dimensional representations of $\mathbf{H}_n(q)$, sending every generator to $q$ and to $-q^{-1}$ respectively. These are the two roots of $x^2 - H_A x - 1$, so both are compatible with the quadratic relation $\sigma^2 = H_A\sigma + 1$. Being algebra homomorphisms, they are multiplicative on words.

*Per-factor product.* $(q + d)(-q^{-1} + d) = -1 + d(q - q^{-1}) + d^2 = d^2 - 1 + d H_A$.

*Stationarity.* $(2d + H_A)^2 - H_A^2 - 4 = 4d^2 + 4dH_A - 4 = 4f(d)$. No division is used.

*Closed form.* Multiplicativity gives $\chi_{\mathrm{sym}}(\beta)\chi_{\mathrm{alt}}(\beta) = \prod_{\text{letters}} f(d)$. The quadratic relation gives $\sigma^{-1} = \sigma - H_A$, so the letter $\sigma^{-1}$ is the case $d = -H_A$. Now evaluate $f$ on the three named classes:

$$
f(0) = -1, \qquad f(-H_A) = H_A^2 - 1 - H_A^2 = -1, \qquad f(-H_A/2) = \tfrac{H_A^2}{4} - 1 - \tfrac{H_A^2}{2} = -\Bigl(1 + \tfrac{H_A^2}{4}\Bigr).
$$

Multiplying gives the stated product, with sign $(-1)^{n_\sigma + n_{\sigma^{-1}} + n_{ud}}$ and the remaining letters contributing $\prod_{d \in P} f(d)$.

*Specialisation and corollary.* The atomic-word specialisation substitutes the letter counts of that word into the closed form. If every $d \in P$ equals $-H_A/2$, each contributes $-(1 + H_A^2/4)$, so the product becomes $(-1)^{\#\beta}(1 + H_A^2/4)^{n_{ud} + |P|}$, where $\#\beta$ is the total number of letters. $\square$
