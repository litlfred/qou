import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Form C's two-loop defect in the corpus's own thermal language

Bean `qou-l4t2`. Owner card (2026-12-04 ~20:26Z): *"Form C: derive δ = Δ_B3"*. This file does
**not** derive the Form C identification δ = Δ_{B₃}. It restates Δ_{B₃} entirely in
corpus-defined terms, which narrows what the identification has to say.

**Thermal step (corpus, `def:reeb-thermal-circle`).** `σ_q = φ_{q⁻²}` multiplies the Reeb
weight-`n` part `A_n` by `q^{−2n}`. On `O_q(SU(2))` it is the modular automorphism of the Haar
state (KMS at unit inverse temperature).

* `deltaB3_eq_thermal`: `Δ_{B₃}(q) = Σ_{n ≥ 1} (1 − σ_q|_{A_n}) / n³`, the **thermal defect**
  `1 − σ_q` on each Reeb charge `n`, weighted by `|ξ|^{−3} = n^{−3}`. This is a definitional
  restatement.
* `kmsMeanCharge_eq`: in the KMS state of `σ_q` on one copy of each weight `n ≥ 0` (Gibbs
  weights `u^n`, `u = q⁻²`), the mean Reeb charge is `⟨ξ⟩ = Σ n uⁿ / Σ uⁿ = 1/(q² − 1)`.
* `kmsMeanCharge_eq_bose`: this equals `1/(eˣ − 1)` at `x = 2 log q = 2ħ`. That is the third
  `x`-derivative of `Δ_{B₃}` (the jet's `Δ''' = 1/(eˣ − 1)`, `BlochDefectJet`,
  `BlochDefectJetAssembly`).

So `Δ_{B₃}` is the third `ħ`-antiderivative (in `x = 2ħ`) of the **KMS mean Reeb charge**,
fixed by its classical-point data (`Δ(0) = 0`, `Δ'(0) = ζ(2)`, `Δ'' ~ log x`). Form C's open
claim becomes: *the two-loop slot is the triple proper-time antiderivative of the mean
thermal charge.* That is still a physical identification, and it is not proved here. No
measured value enters.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalCharge

open Real AlphaEmFormCConditionalContent

/-- The thermal step's eigenvalue on Reeb weight `n`: `σ_q|_{A_n} = q^{−2n}`. -/
noncomputable def thermalEigen (q : ℝ) (n : ℕ) : ℝ := (q ^ 2)⁻¹ ^ n

/-- **`Δ_{B₃}` is the `n^{−3}`-weighted thermal defect.** -/
theorem deltaB3_eq_thermal (q : ℝ) :
    deltaB3 q = ∑' n : ℕ, (1 - thermalEigen q (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := rfl

/-- The KMS mean Reeb charge of one mode per weight `n ≥ 0`, Gibbs weights `σ_q|_{A_n}`. -/
noncomputable def kmsMeanCharge (q : ℝ) : ℝ :=
  (∑' n : ℕ, (n : ℝ) * thermalEigen q n) / (∑' n : ℕ, thermalEigen q n)

/-- **`⟨ξ⟩_{KMS} = 1/(q² − 1)`** for `q > 1`. -/
theorem kmsMeanCharge_eq {q : ℝ} (hq : 1 < q) : kmsMeanCharge q = 1 / (q ^ 2 - 1) := by
  have hq2 : 1 < q ^ 2 := by nlinarith
  set u : ℝ := (q ^ 2)⁻¹ with hu
  have hu0 : 0 ≤ u := by positivity
  have hu1 : u < 1 := inv_lt_one_of_one_lt₀ hq2
  have hnorm : ‖u‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hu0]; exact hu1
  unfold kmsMeanCharge thermalEigen
  rw [← hu, tsum_coe_mul_geometric_of_norm_lt_one hnorm, tsum_geometric_of_lt_one hu0 hu1]
  have h1u : 1 - u ≠ 0 := by linarith
  have hq2' : q ^ 2 - 1 ≠ 0 := by linarith
  have hqq : q ^ 2 ≠ 0 := by positivity
  rw [hu]
  field_simp

/-- **The KMS mean charge is the Bose factor at `x = 2 log q`**, i.e. `Δ_{B₃}'''`. -/
theorem kmsMeanCharge_eq_bose {q : ℝ} (hq : 1 < q) :
    kmsMeanCharge q = 1 / (Real.exp (2 * Real.log q) - 1) := by
  rw [kmsMeanCharge_eq hq, mul_comm, Real.exp_mul, Real.exp_log (by linarith)]
  norm_cast

end FormCThermalCharge
end QOU.Archimedean
