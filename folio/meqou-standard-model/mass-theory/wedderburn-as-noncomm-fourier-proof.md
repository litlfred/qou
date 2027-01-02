The proof rests on one observation. A trace cannot tell apart two elements of a matrix algebra that have the same matrix trace. So once the Hecke algebra is split into matrix blocks, any trace on it can only take a weighted sum of the block traces. Those block traces are the characters, that is, the traces of the non-commutative Fourier coefficients. This is exactly the shape of the inverse Fourier formula.

**Step 1: the Fourier transform.** By [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion), part (ii), which applies because $q$ is not a root of unity, the seminormal representations $\rho_\lambda$ on the standard Young tableaux of shape $\lambda \vdash n$ together give an isomorphism of $H_n(q)$ onto $\bigoplus_{\lambda \vdash n} \mathrm{End}(S^\lambda)$. This is $\mathcal{F}$, and $d_\lambda$ is the number of standard tableaux of shape $\lambda$. The simple modules of a product of the algebras $\mathrm{End}(S^\lambda)$ are exactly the $S^\lambda$, so the $\rho_\lambda$ are all the irreducible representations of $H_n(q)$. The name comes from the symmetric group, the case $q = 1$: there an element $\sum_g f(g)\,g$ is a function $f$ on $S_n$, and its image in the block $\lambda$ is the usual Fourier coefficient $\hat f(\lambda)$.

**Step 2: a trace on a matrix block is a multiple of the matrix trace.** Let $\tau$ be a linear form on $M_d(\mathbb{C})$ with $\tau(XY) = \tau(YX)$, and let $E_{ij}$ be the matrix units. For $i \neq j$, $E_{ij} = E_{ii}E_{ij} - E_{ij}E_{ii}$, so $\tau(E_{ij}) = 0$. Also $E_{ii} - E_{jj} = E_{ij}E_{ji} - E_{ji}E_{ij}$, so all the $\tau(E_{ii})$ share one value $c$. Hence $\tau = c\,\mathrm{Tr}$.

**Step 3: the expansion.** The [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) $\mathrm{tr}_M$ has the trace property, so $\mathrm{tr}_M \circ \mathcal{F}^{-1}$ is a trace on $\bigoplus_\lambda \mathrm{End}(S^\lambda)$. By Step 2 it equals $c_\lambda \mathrm{Tr}$ on each block. Evaluating at $\mathrm{id}_{S^\lambda}$ gives $c_\lambda = P_\lambda / d_\lambda$ with $P_\lambda := \mathrm{tr}_M(e_\lambda)$. Therefore

$$
\mathrm{tr}_M(\beta)
= \sum_{\lambda \vdash n} \frac{P_\lambda}{d_\lambda}\,\mathrm{Tr}\,\hat\beta(\lambda)
= \sum_{\lambda \vdash n} P_\lambda\,\frac{\chi_\lambda(\beta)}{d_\lambda},
\qquad
\sum_{\lambda} P_\lambda = \mathrm{tr}_M(1) = 1 .
$$

The weights sum to $1$ because $\sum_\lambda e_\lambda = 1$. They are uniquely determined. Since $\chi_\lambda(e_\mu) = d_\lambda\,\delta_{\lambda\mu}$, the characters are linearly independent, so no other choice of $P_\lambda$ gives the same functional.

**Step 4: why this is the inverse transform.** For a finite group $G$, Fourier inversion evaluated at the identity reads $f(e) = \sum_\lambda \frac{d_\lambda^2}{|G|}\cdot\frac{\mathrm{Tr}\,\hat f(\lambda)}{d_\lambda}$. A scalar is recovered from the family of Fourier coefficients by taking normalised block traces and weighting them by the Plancherel measure $d_\lambda^2/|G|$. The formula of Step 3 has the same form, with the Plancherel weight replaced by $P_\lambda$. The Markov trace is therefore the inverse Fourier transform at the identity, taken with the complex weights $P_\lambda$ on the spectrum $\{\lambda \vdash n\}$. The weights are known: $P_\lambda / d_\lambda = s_\lambda(q, q^{-1})/[2]_q^{\,n}$ by [the Jones–Markov theorem](#meqou-foundations:thm:jones-markov-trace). The argument above does not use their values.

**Example: one crossing.** For $n = 2$ the algebra is $\mathrm{span}\{1, \sigma_1\}$, and its spectrum has two points, the characters $\sigma_1 \mapsto q$ and $\sigma_1 \mapsto -q^{-1}$. The Fourier coefficients of $a\sigma_1 + b$ are $aq + b$ and $-aq^{-1} + b$. The weights are forced by $P_+ + P_- = 1$ and $qP_+ - q^{-1}P_- = z$, which give $P_+ = (z + q^{-1})/(q + q^{-1})$ and $P_- = (q - z)/(q + q^{-1})$. Then

$$
P_+(aq + b) + P_-(-aq^{-1} + b) = z\,a + b ,
$$

which is the vertex factor $\hat V_i = z a_i + b_i$ of the [Markov-trace product](#meqou-geometry-and-mass:thm:markov-trace-product). Each factor of that product is therefore a two-point inverse Fourier sum. The [mass formula](#thm:wedderburn-mass-formula) reads the values at these two points, $\varepsilon^{\mathrm{sym}}$ and $\varepsilon^{\mathrm{alt}}$, on its chained crossing elements. ∎
