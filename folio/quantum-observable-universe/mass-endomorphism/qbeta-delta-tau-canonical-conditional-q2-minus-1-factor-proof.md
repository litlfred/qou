This proof is conditional on the conjectured [per-block character closed forms](qbeta-per-block-chi-closed-forms.md), through the identification of the three rational functions $\chi_\lambda$ with characters. The factor itself is visible in each of them: $q^2 - 1$ is a factor of each numerator, and what is left is the cofactor $P_\lambda(q)$ of the statement, so $\chi_\lambda(q) = (q^2 - 1) P_\lambda(q)$ for $q > 0$. The weights multiply the characters and do not touch this common factor. Substituting these into the weighted sum and factoring out $(q^2 - 1)$ yields the claim.

**Limitations**

- **Concrete canonical weights.** The hypothesis is satisfied by the $z = q^3/(q^2+1)$ Wenzl–Markov weights $y_{(3)} = (q^4+1)/(q^2+1)^2$, $y_{(2,1)} = q^2/(q^2+1)^2$, $y_{(1^3)} = 0$. These are rational in $q$ and satisfy the normalisation. The hypothesis of the theorem is therefore met by the canonical weights.
- **Higher-order Taylor coefficients of $\Delta\mathrm{tr}_M^{\text{can}}$.** Vanishing at $q = 1$ (order-0) is an immediate consequence. Higher orders depend on the specific behaviour of $y_\lambda(q)$ at $q = 1$, which the dimension-normalisation axiom does not uniquely determine.
- **Bridge to the $c_k$ precision ladder.** The $f$-map itself remains open. What follows provides pre-archimedean structural input for the $f$-map, rather than completing the derivation.

$\square$
