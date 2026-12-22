# Preregistration: does the first Laplacian level carry the mass unit? (2026-12-15)

Owner, verbatim (thread "Fix the unit behind the linear spectral measure"): *"can we see this in
braided monoidoal w/ Laplace there?"*, then *"try. lean prove what you can"*.

Setting: `prop:categorical-dirac-operator-exists` gives `𝒟 = q⁻¹N + ħ_q P` at ring level, with `P`
the A-block of `D²` (item 4). One horizontal step of `𝒟²` weighs `q⁻²` (`squared_weights`), i.e.
two `N` steps. Premise under test (`GeneratorModeUnit`): `I₀²·w₂ = m_e`, `w₂ = ħ_q q⁻²`.

Claims, written before any Lean is attempted. Each is decided by a Lean proof or disproof over a
commutative (ordered) ring; no number, no `q₀`, no measured value.

* **L1.** Laplacian level `j` (the Dirac word `X^{2j}Y`, `j` horizontal steps of `𝒟²`) weighs
  `ħ_q·(q⁻²)ʲ`; level 1 is mode 2.
* **L2.** Normalising Laplacian level `j` gives the class iff `j = 1`. Normalising level 0 fails.
* **L3.** Weighting the levels by the Laplacian's *own* observation law `(1 − q⁻²)(q⁻²)ʲ` (the
  slot-depth law of `FilteredLocality`) and normalising its level 1 does **not** give the class.

Expected: L1, L2 hold and L3 is a no-go, so the Laplacian picture fixes *which level* (the first)
but not *which observation weight* (first-order `ħ_q`, not `1 − q⁻²`). Not tested, and judged
ill-posed as stated: equating the electron's mass `∫_A` on the `σ₀σ₁σ₀` closure with `w₂`, since
`I₀²` carries the unit and `w₂` is dimensionless.
