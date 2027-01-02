Hydrogen $\mathcal{A}(1, 0)$ is the simplest atom: one :refterm[proton]{#meqou-standard-model:categorical-proton}, zero neutrons, one :refterm[electron]{#meqou-standard-model:electron-knot}.

$$
  \mathcal{A}(1, 0)
  = 
  \underbrace{
    \mathcal{B}_3(\nu_r, \nu_g, \nu_b) \oplus \mathcal{L}_H
  }_{\mathfrak{p}\text{ (proton)}}
   \oplus 
  \underbrace{T_{2,3}}_{e^-\text{ (electron)}}
$$

**Knot inventory.**

See [Table 1](#tbl:hydrogen-knot-structure-table1-data).

Total: **3 unknots** + **1 trefoil**, linked by **1 Borromean** + **2 Hopf** links.

**Mass budget.**

See [Table 2](#tbl:hydrogen-knot-structure-table2-data).

The proton's $938$ MeV derives entirely from the Borromean linking of three massless unknots. The electron's $0.511$ MeV derives from vacuum drag (the only mass mechanism for a free trefoil with zero hyperbolic volume). The binding energy ($-13.6$ eV) is negligible on this scale.

**Ionization energy.**

The electron $T_{2,3}$ is Hopf-linked to the proton at the ground state ($n = 1$). The ionization energy is:

$$
  E_{\mathrm{ion}} =  \frac{m_e \cdot \alpha^2}{2}
  =  13.6 \text{ eV}
$$

Here $\alpha$ is the fine structure constant. The framework relates $\alpha$ to the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} via:

$$
  \alpha =  \frac{\tanh(\ln q)}{C_{\mathrm{geom}}}
$$

The fundamental formula for $\alpha$ is the EM coupling projection ([EM coupling projection](#meqou-standard-model:prop:em-coupling-projection)):

$$
  \alpha_{\mathrm{EM}}(q)
  = 
  \frac{q^{-1}}{[9]_q \cdot [10]_q}
$$

The antisymmetric eigenvalue of the $R$-matrix $q^{-1}$ provides the bare coupling at a single crossing. The terms $[9]_q$ and $[10]_q$ are the $q$-deformed crossing numbers of $T_{2,9}$ and $T_{3,5}$, the two torus knots of genus $4$; that they set the coupling is one of the assumptions of the formula (:refterm[N76]{#meqou-foundations:named-choice-n76}). At $q = q_0$, this yields the bare value $\alpha^{-1} \approx 136.823$, which is $-0.155\%$ from CODATA \cite{codata2022}. No parameter is adjusted in that bare value. The Chern-Simons correction that would close the remaining gap is a **conjecture**, not a result: it lives in [the Chern-Simons block](#rem:em-coupling-chern-simons), not in the projection proposition cited above, and its Gram-determinant constant $\kappa$ rests on an unproved step. With the derived Witten value $\kappa \approx 1.722$ and the correction tower resummed, the proton-pinned result is $\alpha^{-1} \approx 137.035935$, still $-468$ ppb from CODATA-2022; exact closure would need $\kappa \approx 1.9153$, which differs from the Witten value by $11.2\%$. See [open problems](#rem:alpha-em-derivation-open-problems).

The two formulations are consistent: $\tanh(\ln q) / C_{\mathrm{geom}} = q^{-1}/([9]_q \cdot [10]_q)$. This fixes $C_{\mathrm{geom}}$:

$$
  C_{\mathrm{geom}}
  = 
  \frac{\tanh(\ln q) \cdot [9]_q \cdot [10]_q}{q^{-1}}
  = 
  \frac{(q^2 - 1) \cdot [9]_q \cdot [10]_q}{q^2 + 1}
   \approx  14.26.
$$

**Physical reading:** the electromagnetic coupling is the antisymmetric braiding eigenvalue $q^{-1}$ divided by $[9]_q \cdot [10]_q$, the product of the $q$-integers of the crossing numbers of the two torus knots of genus $4$. In the crossing-asymmetry form $\alpha = \tanh(\ln q)/C_{\mathrm{geom}}$, the factor $\tanh(\ln q) = (q - q^{-1})/(q + q^{-1})$ acts as the EM-to-strong ratio, while $C_{\mathrm{geom}}$ absorbs these $q$-integers.

The $\alpha^2$ dependence of the ionisation energy reflects **two Skein resolutions**: the mediating :refterm[photon]{#meqou-standard-model:photon} must resolve one crossing at the electron and one at the proton.

**Shell transitions.**

Exciting the electron from shell $n$ to shell $n'$ alters the Hopf linking level. The energy is:

$$
  \Delta E_{n \to n'}
  =  13.6 \left(\frac{1}{n^2} - \frac{1}{n'^2}\right)
  \text{ eV}
$$

The $1/n^2$ dependence is a heuristic, not a derivation: the argument is that the :refterm[crossing energy]{#meqou-standard-model:crossing-energy} of a level-$n$ Hopf link scales as $1/n^2$ because the Seifert surface area grows as $n^2$. The 13.6 eV scale is a measured input, used only at this comparison.

See [Table 3](#tbl:hydrogen-knot-structure-table3-data).
