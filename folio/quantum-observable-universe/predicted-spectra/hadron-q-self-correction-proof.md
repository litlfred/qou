The proposition has two layers, and they have different status. The formula $\delta q = \ell_{\mathrm{net}}\,\hbar_q^2/A^2$ is a modelling postulate: we explain where its shape comes from, but we do not derive it from the canonical action. Everything after the formula, the sign of the shift and how it moves under beta decay, is exact algebra and follows from the formula alone.

**Where the formula comes from.** The $q$-deformed wedge product $\wedge_q$ of the [canonical action](#prop:qou-canonical-action) weights proton--proton crossings by $q$, neutron--neutron crossings by $q^{-1}$, and proton--neutron crossings by the bar-invariant average $(q + q^{-1})/2$. A bar-invariant weight is symmetric under $q \mapsto q^{-1}$, so the mixed crossings are taken to produce no shift in $q$. What remains is the imbalance between the like-pair crossings, counted by the number of pairs of each kind. The coefficient $\hbar_q^2$ and the normalisation $A^{-2}$ are the postulated part. A derivation would compute, in the gauge sector of the action, the first-order response of $q$ to this imbalance; we do not have that computation, and a naive density argument does not fix the power of $A$, since spreading $\ell_{\mathrm{net}}$ over a volume proportional to $A$ would give $A^{-1}$ instead.

**The net crossing number.** A nucleus with $p$ protons has $\binom{p}{2}$ proton--proton pairs and $\binom{n}{2}$ neutron--neutron pairs, so

$$
  \ell_{\mathrm{net}}(p, n) = \frac{p(p-1) - n(n-1)}{2} = \frac{(p - n)(p + n - 1)}{2} = \frac{(p-n)(A-1)}{2}.
$$

The middle step is the factorisation $p^2 - n^2 - (p - n) = (p - n)(p + n - 1)$.

**The sign of the shift.** For $A \geq 2$ the factor $A - 1$ is positive, so $\ell_{\mathrm{net}}$ has the sign of $p - n$. The prefactor $\hbar_q^2/A^2$ is positive, because $\hbar_q = 1 - q_0^{-1}$ vanishes only at the classical value $q_0 = 1$, so $\delta q$ has the same sign as $p - n$. For $A = 1$ both binomials vanish and there is no shift. Hence $q_{\mathrm{eff}} < q_0$ for neutron-rich nuclei and $q_{\mathrm{eff}} > q_0$ for proton-rich ones, which is the last sentence of the proposition.

**Change under beta decay.** Converting one neutron to a proton at fixed $A$ changes the net count by $\ell_{\mathrm{net}}(p+1, n-1) - \ell_{\mathrm{net}}(p, n) = \bigl((p - n + 2) - (p - n)\bigr)(A-1)/2 = A - 1$, so each $\beta^-$ step raises $q_{\mathrm{eff}}$ by $(A-1)\,\hbar_q^2/A^2$. $\square$
