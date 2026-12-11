1. **The pre-$\tau$ object.** By definition
   $\mathrm{Vol}_q(\beta) = \mathrm{tr}_M(\beta)$. The braid generators map to
   $T_i$ and their inverses to $T_i - h$, so the Hecke normal form of $\beta$ is a
   $\mathbb{Z}[h]$-linear combination of standard basis elements $T_w$. By the
   hypothesis (item 1 of the [cleared mass trace conjecture](#conj:full-pole-structure-mass-trace))
   each $\mathrm{tr}_M(T_w)$ is a polynomial in $z = q^{3}/(q^{2}+1)$ with coefficients
   in $\mathbb{Z}[h]$, $h = q - q^{-1}$, and by linearity of the trace so is
   $\mathrm{tr}_M(\beta)$. Since $z$ and $h$ lie in
   $\mathbb{Z}[q^{\pm 1}][(q^{2}+1)^{-1}]$, so does $\mathrm{Vol}_q(\beta)$:
   that subring contains $z = q^3 \cdot (q^2+1)^{-1}$ (a product of a power of $q$
   and the inverted element) and $h = q - q^{-1}$, and a subring is closed under
   the sums and products that build a polynomial in $z$ with coefficients in
   $\mathbb{Z}[h]$. No absolute value, logarithm or limit is used at this stage.
   The formal check is `QOU.Torsion.preTau_mem`, with $u = q^2+1$ as an explicit hypothesis; the polynomial form of the trace enters `QOU.Torsion.topological_mass_formula_algebraic` as the hypothesis `htr`, not as a proved fact.
2. **The specialisation.** $\tau_{\mathrm{arch}}$ evaluates this element at
   $q = q_0$, which is defined because $q_0^{2} + 1 \neq 0$. Only then are the
   archimedean operations applied: the absolute value and, since $\mathrm{Vol}_{q_0}(\beta)\neq0$ by hypothesis, the logarithm give
   $\Phi_1(\beta) = \ln\lvert\mathrm{Vol}_{q_0}(\beta)\rvert$, and dividing by
   $\hbar_{q_0}^{2}$ gives $\mathfrak{m}_{\mathrm{alg}}(\beta)$.

For item 2, if $\hbar_q^2$ is a unit then multiplying $\mathfrak{m}\,\hbar_q^{2} = \Phi_1$ by its inverse gives $\mathfrak{m} = \Phi_1 \hbar_q^{-2}$, and conversely; so the closed form is the only solution (`QOU.Torsion.algebraicMass_unique`). The displayed identity is thus a well-defined definition of
$\mathfrak{m}_{\mathrm{alg}}$, and item 1 says its only pre-$\tau$
input is algebraic. Both items are bundled in `QOU.Torsion.topological_mass_formula_algebraic`. The tower terms $\Phi_q(|\hat V_i|)$ of the
[unified knot mass formula](#conj:knot-mass-formula-unified) are not used: they
contain an absolute value and are themselves archimedean.

The identification of $\Phi_1(\beta)$ with the hyperbolic volume
$\mathrm{Vol}(K)$ is pending. It is conditional on the volume
conjecture and is recorded separately in
[Topological mass formula (Archimedean)](#conj:topological-mass-formula).
$\square$
