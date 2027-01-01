The derivation is conditional on two inputs, named here before they are used. The first is the single-wrap picture of the nucleons as products of [typed crossing operators](#def:typed-crossing-operator) in $H_3(q)$, which is part of the [Borromean quark model](#def:borromean-quark). The second is the decay functional: the $Q$-value is taken to be $|\mathrm{tr}_M(\Delta)|$ times the energy scale $E_0$ of the [energy-scale remark](#rem:energy-scale-planck), where $\Delta$ is the neutron element minus the proton element. Everything between these two inputs is algebra in $H_3(q)$ and holds for every $q > 1$.

**The idea.** A proton and a neutron differ in one quark, $uud$ against $udd$. In the typed-crossing model the flavour of a quark is felt only through the crossings it takes part in, so the two nucleon elements differ only in the correction terms that the $d$ quarks attach to their crossings. Subtracting the two elements cancels the shared part and leaves a short element $\Delta$ built from $\mathbf{1}$, $\sigma_0$ and $\sigma_1$. A trace turns $\Delta$ into a number, and $E_0$ turns that number into an energy. Since $E_0$ is built from $m_e$ and $q$, and the trace values are rational in $q$, the result uses no input beyond $m_e$ and $q$.

**Step 1: the two nucleon elements.** Write $h = q - q^{-1}$. In a single wrap the generator $\sigma_0$ crosses strands one and two, and $\sigma_1$ crosses strands two and three. The typed crossing rule replaces $\sigma_k$ by $\sigma_k$ for a $uu$ pair, by $\sigma_k - h$ for a $dd$ pair and by $\sigma_k - \tfrac h2$ for a mixed pair. For the proton $[u,u,d]$ the first crossing is $uu$ and the second is mixed, so

$$
  \mathrm{NF}(p) = \sigma_0\bigl(\sigma_1 - \tfrac h2\bigr) = L_+ - \tfrac h2\,\sigma_0,
  \qquad L_+ = \sigma_0\sigma_1 .
$$

For the neutron $[u,d,d]$ the first crossing is mixed and the second is $dd$, so

$$
  \mathrm{NF}(n) = \bigl(\sigma_0 - \tfrac h2\bigr)(\sigma_1 - h)
  = L_+ - h\,\sigma_0 - \tfrac h2\,\sigma_1 + \tfrac{h^2}{2}\,\mathbf{1}.
$$

Both products are already in normal form, since neither contains a repeated generator.

**Step 2: the difference.** Subtracting, the $L_+$ terms cancel because both nucleons carry the same pair of generators in the same order:

$$
  \Delta = \mathrm{NF}(n) - \mathrm{NF}(p) = \tfrac{h^2}{2}\,\mathbf{1} - \tfrac h2\,\sigma_0 - \tfrac h2\,\sigma_1 .
$$

The whole flavour difference therefore lives in the vacuum channel $\mathbf{1}$ and the two single-crossing channels.

**Step 3: the trace.** The [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) is linear with $\mathrm{tr}_M(\mathbf{1}) = 1$ and $\mathrm{tr}_M(\sigma_i) = z$. Applied to $\Delta$ it gives

$$
  \mathrm{tr}_M(\Delta) = \frac{h^2}{2} - h z = -\frac{h\,(2z - h)}{2}.
$$

At $z = q^3/(q^2+1)$, $2z - h = (q^4+1)/\bigl(q(q^2+1)\bigr) > 0$, and $h > 0$ for $q > 1$, so the trace is negative and

$$
  \bigl|\mathrm{tr}_M(\Delta)\bigr| = \frac{(q^2-1)(q^4+1)}{2q^2(q^2+1)} .
$$

**Step 4: the energy.** Multiplying by $E_0 = m_e/\bigl(q(q-1)(1-\hbar_q^2)\bigr)$ with $\hbar_q = 1 - q^{-1}$, and using $1 - \hbar_q^2 = (2q-1)/q^2$, the second input gives

$$
  \mathfrak{Q}_\beta = \bigl|\mathrm{tr}_M(\Delta)\bigr|\,E_0
  = \frac{m_e\,(q+1)(q^4+1)}{2q\,(q^2+1)(2q-1)} .
$$

This is a rational function of $q$ times $m_e$, which is the claim. With the order-zero scale $m_e/\bigl(q(q-1)\bigr)$ in place of $E_0$ the same steps give the same trace times that scale.

**Why the choice of representative does not matter.** At $z = q^3/(q^2+1)$ the sign block $(1^3)$ of $H_3(q)$ carries trace weight zero. On that block every $\sigma_i$ acts by $-q^{-1}$, so $\Delta$ acts there by $\tfrac{h^2}{2} + \tfrac hq = \tfrac12(q^2 - q^{-2})$, which is not zero. The trace does not see this component, so any element with the same projection onto the two-row blocks gives the same $\mathfrak{Q}_\beta$. The result depends on $\Delta$ only modulo the trace radical.

**Comparison with the coordinate sum.** Weighting every basis element by $1$, which is the trace at $z = 1$, Step 3 gives $\tfrac{h^2}{2} - h = \tfrac{h(h-2)}{2}$ instead. This is a different functional, and $z = 1$ is not a root of the two-row Markov condition, so it serves only as a cross-check of the algebra in Steps 1 and 2.
