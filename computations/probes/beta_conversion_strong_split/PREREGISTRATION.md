# Preregistration: the model's own strong-part change per β⁻ conversion (bean qou-ymc9)

Written 2026-12-05, before any number below was computed.

## Question

Fit the composite β⁻ binding-difference residual dΔB = ΔB_pred − ΔB_AME on 1009 measured
transitions to asymmetry, pairing and Coulomb shapes and a constant of about +3.0 MeV per transition
is left over (`composite_beta_error_split`, M6). The bean asks whether that constant comes from
the model itself: the strong part counts pn and like-nucleon edges differently (like/pn = 0.788).
Does converting one neutron into a proton at fixed A change the model's strong part by an amount
with an A-independent piece of about 3 MeV?

## What is computed (production evaluator, no new parameter)

For each transition (A, Z) → (A, Z+1) in the 1009 set, with
`TetrahedralSimplicialEvaluator.evaluate` (the strong part used by production `B_pred`):

* ΔE = edge sum change, ΔF = face sum change, ΔT = tetra sum change, ΔH = hinge sum change;
  ΔS = ΔE + ΔF + ΔT + ΔH; ΔC = change in corpus Coulomb `coulomb_energy_mev`.
* Identity check: ΔS − ΔC equals ΔB_pred from the mass table to 1e-6 MeV.

## Tests (decided now)

* **T1 (constant component).** For each piece, its mean over the transitions in the A bands
  1–19, 20–59, 60–149, 150+. A piece "carries a constant" if its band means agree to within
  1 MeV across all four bands AND the common value is between +1.5 and +6 MeV in magnitude.
* **T2 (absorption).** Add each piece's Δ as a regressor next to the M6 shapes
  (asymmetry, pairing, Coulomb, constant). The constant is "traced" to a piece if adding it moves
  the fitted constant to within ±1 MeV of 0 while the piece's coefficient stays within [0.5, 2].
* Outcome rules: if T1 and T2 both pass for one piece, record "the constant is the model's own
  piece X" and state what a derived correction to X would have to be. Otherwise record a
  scope-(a) negative: no piece of the model's strong part supplies the per-transition constant
  alone, consistent with the ablation finding (`2026-12-04-composite-qbeta-error-ablation.md` §3)
  that the constant is the A-dependence of the missing symmetry energy.

All fitted coefficients are comparison only. AME values enter only as the comparison side. No
coefficient is wired anywhere. mpmath throughout.
