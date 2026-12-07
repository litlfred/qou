The four degenerations are of two kinds. Items 1 and 4 are limits of explicit functions of $q$, and both follow from $\hbar_q \to 0$. Items 2 and 3 are part of what the [classical limit functor](#def:classical-limit-functor) is defined to do, and the proof only checks that they are consistent with the explicit formulas.

*Item 1.* $\hbar_q = 1 - q^{-1}$ is continuous at $q = 1$, where it takes the value $0$, so $\hbar_q \to 0$ as $q \to 1^{+}$. For $q > 1$ it is strictly positive, since $q^{-1} < 1$.

*Item 4.* The Reeb period is $\Omega_q = \hbar_q^{-1}$. By item 1, $\hbar_q$ tends to $0$ through positive values as $q \to 1^{+}$, so its inverse tends to $+\infty$.

*Item 2.* Differential smoothing is clause 2 of the definition of $\mathcal{L}$. On monomials it is visible directly: the Jackson derivative gives $D_q z^n = \frac{1 - q^n}{1 - q}\, z^{n-1}$, and $\frac{1 - q^n}{1 - q} = 1 + q + \cdots + q^{n-1} \to n$, so $D_q z^n \to n z^{n-1} = \frac{d}{dz} z^n$, and by linearity the same holds on polynomials.

*Item 3.* Braiding trivialisation is clause 3 of the definition: the braiding specialises to the symmetric swap, which is the statement $R(q) \to \mathrm{id} \otimes \mathrm{id}$ for the $R$-matrix composed with the flip.

Items 1 and 4 are the Lean theorem `quantum_gap_collapse`, which bundles `planck_tendsto_zero` and `reeb_period_tendsto_atTop`; items 2 and 3 are stated in `ClassicalLimitFunctor`. The closing identification of $\mathcal{L}(A_q)$ with the coordinate ring of the classical Bring's curve, and the descent of self-duality to Serre duality, are not proved here. $\square$
