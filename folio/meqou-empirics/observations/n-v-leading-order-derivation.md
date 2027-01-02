*This remark records a selected closed form, not a derived one.*

The electroweak number $N_v = 3v/m_e$ is compared with the closed form
$$
  N_v \;=\; |S_5| \cdot q_0^{90} \;=\; 120 \cdot q_0^{90}.
$$
The corresponding electroweak scale is $v = 244.79 \;\mathrm{GeV}$, which is $0.58\%$ below $v = (\sqrt{2}\,G_F)^{-1/2}$ from the CODATA Fermi constant \cite{codata2022}.

**The arithmetic.** The form has two integers, the prefactor $120$ and [the tower depth $90$](#def:n-v-tower-depth-ninety). If $v = 40\,q^{90}(1 + e)\,m_e$, then $N_v = 3v/m_e = 120\,q^{90}(1 + e)$, for every $q$ and every $e$. So the relative error of $N_v$ is that of $v$, and nothing else enters.

**Why the fit does not support the two integers.** Let $q > 1$ and let $c > 0$ be any prefactor with $c \le N_v$. The numbers $c,\, cq,\, cq^2, \dots$ grow without bound, each by a factor $q$ over the last, so exactly one depth $n$ has
$$c\,q^n \;\le\; N_v \;<\; c\,q^{n+1}.$$
Every prefactor therefore has a depth that comes within one factor $q$ of $N_v$. Among many prefactors, some come much closer. A small residual for one pair of integers is not evidence for that pair.

**Not a law in $q$.** In units of the electron mass, the muon and the proton grow without bound as $q$ comes down to $1$, by the [lepton relation](#def:muon-lepton-relation) and the [proton relation](#meqou-standard-model:def:proton-borromean-assembly), and a form $c\,q^n$ does not. If $v$ is at least the proton mass for $q$ near $1$, no prefactor and depth give $v/m_e$ for every $q$ ([`no_power_law`](../../quantum-observable-universe/lean/QOU/Observations/VevNoPowerLaw.lean)). The closed form can hold at single values of $q$ only.

**The two integers are choices.** The depth $90$ is selected by its residual. The prefactor $120$ is read as the order of $S_5$, the symmetry group of Bring's surface. The group $S_5$ does act on the Hecke algebra without changing the Markov trace, with $120$ as the factor of the group sum. But [the same holds for the other symmetric groups](#meqou-standard-model:prop:trace-fixing-symmetric-group-action), with their own orders, so this action does not select the number $120$.

**The remaining difference.** The CODATA value corresponds to $N_v = 120 \cdot q_0^{90.0558}$. No origin of the extra $0.0558$ is known.
