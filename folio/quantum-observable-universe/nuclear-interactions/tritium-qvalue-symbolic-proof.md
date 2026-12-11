Tritium has one proton and two neutrons, so its $\beta^-$ decay converts one of the two neutrons and leaves one proton and one neutron as spectators. The [branching factorisation](#prop:branching-qvalue-factorization) reduces the sum over all $4^3$ channel configurations to the product of one channel sum per spectator and one difference for the converting nucleon. The closed form is that product written out in $q$. The step from the configuration sum to the $Q$-value is the identification $Q = (\Sigma_{\mathrm{char}} + \delta_A)\,m_e$ of the [parity offset](#rem:positron-correction) with $\delta_3 = 0$ for odd $A \geq 3$; that identification is the hypothesis of the statement, $Q = a\,b\,(a-b)\,m_e$, and the argument below is conditional on it. The proof only substitutes the two channel sums into it and simplifies; the condition $q > 1$ is used for the sign.

**Step 1: the factorisation at $(Z, N) = (1, 2)$.** The branching factorisation gives $\Sigma_{\mathrm{char}} = a^Z b^{N-1}(a - b)$, where $a$ and $b$ are the proton and neutron channel sums of the [spectator normalisation](#def:spectator-normalization). With $Z = 1$ and $N - 1 = 1$ this is

$$
  \Sigma_{\mathrm{char}} = a\,b\,(a - b).
$$

**Step 2: the channel sums.** The spectator normalisation fixes $a = -h/2 = -(q^2-1)/(2q)$ and $b = -3(q^2-1)(q^2+1)^2/(4q^3)$. Their difference is

$$
  a - b = \frac{-2q^2(q^2-1) + 3(q^2-1)(q^2+1)^2}{4q^3}
  = \frac{(q^2-1)(3q^4 + 4q^2 + 3)}{4q^3},
$$

since $3(q^2+1)^2 - 2q^2 = 3q^4 + 4q^2 + 3$.

**Step 3: the product.** The two negative signs of $a$ and $b$ cancel, so

$$
  a\,b\,(a - b)
  = \frac{q^2-1}{2q}\cdot\frac{3(q^2-1)(q^2+1)^2}{4q^3}\cdot\frac{(q^2-1)(3q^4+4q^2+3)}{4q^3}
  = \frac{3(q^2-1)^3(q^2+1)^2(3q^4+4q^2+3)}{32\,q^7}.
$$

By the hypothesis $Q = a\,b\,(a-b)\,m_e$, multiplying by $m_e$ gives the stated closed form. Every factor is positive for $q > 1$, so the predicted $Q$-value is positive, as a decay requires; this matches the odd-$A$ sign rule of the [parity regime selection](#thm:parity-regime-selection), under which the spectator factor $a^Z b^{N-1}$, a product of $A - 1 = 2$ negative numbers, is positive, while $a - b > 0$ by Step 2. $\square$
