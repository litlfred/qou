# The level weight q² as a KMS modular factor (bean qou-h1e0)

Date 2026-12-18. Carl 17:09Z: "can we derive the link?" (Convention D level weight t = q² versus the Boltzmann factor
e^{−βΔ} of Kashcheyevs, arXiv:1110.6264). Lean `QOU/Nuclear/ModularLevelWeight.lean` (no sorry).

## Literature
- S. L. Woronowicz, Twisted SU(2) group (1987), library entry woronowicz1987-twisted-su2: the Haar state is KMS for the
  modular group. Corpus: maximal-torus-kms-csco-and-sl3-modular (modular operator M_E = E⁻¹Eᵀ).
- Kashcheyevs 2011 (arXiv:1110.6264), eq. (13): equidistant Fermi gas, Z_n = q^{n(n−1)/2}/(q;q)_n with q = e^{−βΔ}.

## Result
M_E = diag(−q, −q⁻¹) for the standard form, ratio q². A state in the modular ratio has density ρ(1 + q²) = q², the
Convention D density and the Fermi–Dirac occupation at fugacity q². Level weights t^k step by t. Hence, in modular
units (β = 1), the Pauli ladder is equally spaced with step −2 ln q. Derived: the dimensionless link βΔ = −2 ln q.
Not derived: the energy unit 1/β of the modular flow, so the ladder spacing in MeV stays a premise.
