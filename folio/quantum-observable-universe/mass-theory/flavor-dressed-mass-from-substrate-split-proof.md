**Scope.** This proof assumes [the aether flavor split conjecture](#conj:flavor-split-aether-mass), read at leading order as the exact equality $m_{\mathfrak{n}} - m_{\mathfrak{p}} = M_N\,(q-1)^2(1-q^{-4})/3$. Under that reading it proves the displayed splitting with the $O\bigl((\Delta m/M_N)^2\bigr)$ term absent, together with $\mu_{\mathfrak{d}} = \mu_{\mathfrak{u}} + M_N\, s(q)$ for the factor $s(q)$ below. The conjecture itself is not proved here.

**Idea.** The pair Skein formula makes the nucleon masses linear in the two dressed quark masses, and in the difference $m_{\mathfrak{n}} - m_{\mathfrak{p}}$ everything cancels except one multiple of $\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}$. The multiplier is the constant $\kappa$, which is invertible for $q > 0$. So the quark splitting is the nucleon splitting divided by $\kappa$, and the conjecture supplies the nucleon splitting as $M_N$ times a function of $q$.

**Step 1: the pair mass is linear in the two weights.** Let $\mu = \mu_{\mathfrak{u}}, \mu_{\mathfrak{d}}$ be the values of the [flavor dressing functor](#def:flavor-dressing-functor). By the [pair Skein mass formula](#lem:pair-skein-mass-formula), with $z = q^3/(q^2+1)$ and $h = q - q^{-1}$,

$$
\mathcal{S}_{ab} = \mathrm{tr}_M(\mu_a \sigma + \mu_b \sigma^{-1}) = \mu_a z + \mu_b (z - h),
$$

because $\mathrm{tr}_M(\sigma) = z$ and $\sigma^{-1} = \sigma - h$ by the Hecke relation $\sigma^2 = h\sigma + 1$.

**Step 2: the nucleon difference isolates $\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}$.** The [nucleon map](#prop:terminal-resolution) takes the proton and neutron to the sums of their pair masses in the strand orders $(\mathfrak{u}, \mathfrak{u}, \mathfrak{d})$ and $(\mathfrak{u}, \mathfrak{d}, \mathfrak{d})$: $m_{\mathfrak{p}} = \mathcal{S}_{\mathfrak{u}\mathfrak{u}} + 2\mathcal{S}_{\mathfrak{u}\mathfrak{d}}$ and $m_{\mathfrak{n}} = 2\mathcal{S}_{\mathfrak{u}\mathfrak{d}} + \mathcal{S}_{\mathfrak{d}\mathfrak{d}}$. The two mixed pairs are common to both and cancel, leaving

$$
m_{\mathfrak{n}} - m_{\mathfrak{p}} = \mathcal{S}_{\mathfrak{d}\mathfrak{d}} - \mathcal{S}_{\mathfrak{u}\mathfrak{u}} = (2z - h)(\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}) = \kappa\,(\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}),
$$

where the constant is computed over the common denominator $q(q^2+1)$:

$$
\kappa = 2z - h = \frac{2q^4 - (q^4 - 1)}{q(q^2 + 1)} = \frac{q^4 + 1}{q(q^2 + 1)} .
$$

This is the nucleon form of the pair Skein formula, $(m_{\mathfrak{n}} - m_{\mathfrak{p}})\,q(q^2+1) = (q^4+1)(\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}})$. It is a consequence of linearity of the trace alone, and no value of $q$ is used.

**Step 3: divide by $\kappa$ and insert the conjecture.** Since $q > 1$, both $q^4 + 1$ and $q(q^2+1)$ are positive, so $\kappa$ is invertible and

$$
\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}} = (m_{\mathfrak{n}} - m_{\mathfrak{p}}) \cdot \frac{q(q^2+1)}{q^4+1} .
$$

Substituting the conjectured nucleon splitting gives

$$
\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}} = M_N\, s(q), \qquad
s(q) = \frac{(q-1)^2(1 - q^{-4})}{3}\cdot\frac{q(q^2+1)}{q^4+1},
$$

which is the first display of the proposition, and adding $\mu_{\mathfrak{u}}$ to both sides gives $\mu_{\mathfrak{d}} = \mu_{\mathfrak{u}} + M_N s(q)$.

**Step 4: the factored form.** With $\hbar_q = 1 - q^{-1}$, $h_q = q - q^{-1}$ and $[2]_q = q + q^{-1}$,

$$
\hbar_q^2\, h_q\, [2]_q = \frac{(q-1)^2}{q^2}\,(q^2 - q^{-2}) = (q-1)^2(1 - q^{-4}),
$$

so $s(q) = \tfrac13\,\hbar_q^2\, h_q\, [2]_q\,\kappa^{-1}$, the second display. At the classical point $q = 1$ the factor $(q-1)^2$ makes the splitting vanish. ∎
