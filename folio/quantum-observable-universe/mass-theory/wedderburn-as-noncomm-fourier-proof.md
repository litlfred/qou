The proof rests on one observation. A trace cannot tell apart two elements of a matrix algebra that have the same matrix trace. So once the Hecke algebra is split into matrix blocks, any trace on it can only take a weighted sum of the block traces. Those block traces are the characters, that is, the traces of the non-commutative Fourier coefficients. This is exactly the shape of the inverse Fourier formula. That $H_n(q)$ at generic $q$ splits into matrix blocks is part of [Hoefsmit's seminormal form](#prop:hoefsmit-seminormal-form); see also \cite{geck2000}.

**Step 1: the Fourier transform.** Work over the field $K = \mathbb{Q}(q)$, so $q$ is generic, with $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$. Over $K$ the algebra $H_n(q)$ is split semisimple, with simple modules $S^\lambda$ labelled by partitions $\lambda \vdash n$ and of dimension $d_\lambda$ equal to the number of standard Young tableaux of shape $\lambda$ \cite{geck2000}. By Wedderburn–Artin the map

$$
\mathcal{F}\colon H_n(q) \longrightarrow \bigoplus_{\lambda \vdash n} \mathrm{End}_K(S^\lambda),
\qquad
\beta \longmapsto \hat\beta := \bigl(\rho_\lambda(\beta)\bigr)_{\lambda \vdash n},
$$

is an isomorphism of algebras. This map is the non-commutative Fourier transform: at $q = 1$, for $\beta$ a permutation, $\hat\beta(\lambda)$ is the usual Fourier coefficient of a function on $S_n$ at the irreducible $\lambda$. Write $e_\lambda = \mathcal{F}^{-1}(\mathrm{id}_{S^\lambda})$ for the central idempotent of the block $\lambda$, and $\chi_\lambda(\beta) = \mathrm{Tr}\,\rho_\lambda(\beta)$ for its character.

**Step 2: a trace on a matrix block is a multiple of the matrix trace.** Let $\tau$ be a linear form on $M_d(K)$ with $\tau(XY) = \tau(YX)$, and let $E_{ij}$ be the matrix units. For $i \neq j$, $E_{ij} = E_{ii}E_{ij} - E_{ij}E_{ii}$, so $\tau(E_{ij}) = 0$. Also $E_{ii} - E_{jj} = E_{ij}E_{ji} - E_{ji}E_{ij}$, so all the $\tau(E_{ii})$ share one value $c$. Hence $\tau = c\,\mathrm{Tr}$.

**Step 3: the expansion.** The [Jones–Markov trace](#thm:jones-markov-trace) $\mathrm{tr}_M$ has the trace property, so $\mathrm{tr}_M \circ \mathcal{F}^{-1}$ is a trace on $\bigoplus_\lambda \mathrm{End}(S^\lambda)$. By Step 2 it equals $c_\lambda \mathrm{Tr}$ on each block. Evaluating at $\mathrm{id}_{S^\lambda}$ gives $c_\lambda = P_\lambda / d_\lambda$ with $P_\lambda := \mathrm{tr}_M(e_\lambda)$. Therefore

$$
\mathrm{tr}_M(\beta)
= \sum_{\lambda \vdash n} \frac{P_\lambda}{d_\lambda}\,\mathrm{Tr}\,\hat\beta(\lambda)
= \sum_{\lambda \vdash n} P_\lambda\,\frac{\chi_\lambda(\beta)}{d_\lambda},
\qquad
\sum_{\lambda} P_\lambda = \mathrm{tr}_M(1) = 1 .
$$

The weights are uniquely determined. Since $\chi_\lambda(e_\mu) = d_\lambda\,\delta_{\lambda\mu}$, the characters are linearly independent, so no other choice of $P_\lambda$ gives the same functional.

**Step 4: why this is the inverse transform.** For a finite group $G$, Fourier inversion evaluated at the identity reads $f(e) = \sum_\lambda \frac{d_\lambda^2}{|G|}\cdot\frac{\mathrm{Tr}\,\hat f(\lambda)}{d_\lambda}$. A scalar is recovered from the family of Fourier coefficients by taking normalised block traces and weighting them by the Plancherel measure $d_\lambda^2/|G|$. The formula of Step 3 has the same form, with the Plancherel weight replaced by $P_\lambda$. The Markov trace is therefore the inverse Fourier transform at the identity, taken with respect to the measure $P_\lambda$ on the spectrum $\{\lambda \vdash n\}$. Explicit Young-diagram formulas for $P_\lambda$ are due to Jones \cite{jones1987}. The argument above uses only that the $P_\lambda$ exist.

**Step 5: the same mechanism in the mass formula.** The smallest case shows the mechanism inside the mass formula. A single crossing generates the two-dimensional algebra $\mathrm{span}\{1, \sigma_i\}$. Its spectrum has two points, the characters $\sigma_i \mapsto q$ and $\sigma_i \mapsto -q^{-1}$, and the Fourier coefficients of $a\sigma_i + b$ are $aq + b$ and $-aq^{-1} + b$. The weights are forced by $P_+ + P_- = 1$ and $qP_+ - q^{-1}P_- = z$, which give $P_+ = (z + q^{-1})/(q + q^{-1})$ and $P_- = (q - z)/(q + q^{-1})$. Then

$$
P_+(aq + b) + P_-(-aq^{-1} + b) = z\,a + b ,
$$

which is exactly the vertex factor $\hat V_i = z a_i + b_i$ of the [Markov-trace product](#thm:markov-trace-product). Each factor of that product is therefore a two-point inverse Fourier sum. The invariants of the [Wedderburn mass formula](#thm:wedderburn-mass-formula) are read off the Fourier coefficients at the extremal partitions. For $(n)$ and $(1^n)$, $\hat\beta(\lambda)$ is the scalar $\varepsilon^{\mathrm{sym}}(\beta)$ or $\varepsilon^{\mathrm{alt}}(\beta)$, and $(n-1,1)$ carries the standard-block datum. So the character expansion that drives the mass formula is the inverse non-commutative Fourier transform of Steps 1–4, restricted to these blocks. ∎
