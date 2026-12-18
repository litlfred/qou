import HeckeTemperleyLieb.HoefsmitV21CosSymmetrization
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# Archimedean Specialisation of `HoefsmitV21CosSymmetrization`

Instantiates the root-parameterised algebraic `HoefsmitV21CosSymmetrization`
identities over `ℝ` with `b = Real.sqrt (hoefsmit_b_sq q)` and trigonometric
`Real.cos` / `Real.arccos` eigenphases.

Archimedean step: T2 eigenphase_forced_real (the eigenphase `arccos`; the root `b` is `√` of a nonnegative polynomial).
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal

open QOU.BraidKnot Matrix

/-- Nonnegativity of `hoefsmit_b_sq q` for nonzero `q : ℝ`. -/
lemma hoefsmit_b_sq_nonneg (q : ℝ) (hq : q ≠ 0) :
    0 ≤ hoefsmit_b_sq q := by
  rw [hoefsmit_b_sq_closed_form q hq.isUnit (by positivity : q ^ 2 + 1 ≠ 0).isUnit,
    Ring.inverse_eq_inv']
  positivity

/-- Archimedean positive coupling root `Real.sqrt (hoefsmit_b_sq q)`. -/
noncomputable def hoefsmitBReal (q : ℝ) : ℝ :=
  Real.sqrt (hoefsmit_b_sq q)

/-- `hoefsmitBReal q` satisfies `b² = hoefsmit_b_sq q`. -/
lemma hoefsmitBReal_sq (q : ℝ) (hq : q ≠ 0) :
    (hoefsmitBReal q) ^ 2 = hoefsmit_b_sq q :=
  Real.sq_sqrt (hoefsmit_b_sq_nonneg q hq)

/-- Archimedean `σ_1` matrix instantiated at `hoefsmitBReal q`. -/
noncomputable def hoefsmit_sigma1_real (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  hoefsmit_sigma1 q (hoefsmitBReal q)

theorem hoefsmit_sigma1_real_hecke_quadratic (q : ℝ) (hq : q ≠ 0) :
    hoefsmit_sigma1_real q * hoefsmit_sigma1_real q
      = (q - q⁻¹) • hoefsmit_sigma1_real q + 1 := by
  have h := hoefsmit_sigma1_hecke_quadratic q (hoefsmitBReal q) hq.isUnit
    (by positivity : q ^ 2 + 1 ≠ 0).isUnit (hoefsmitBReal_sq q hq)
  rwa [Ring.inverse_eq_inv'] at h

/-- Trigonometric `arccos` eigenphase identity for bounded real traces `|t| ≤ 2`. -/
theorem eigenphase_forced_real (t : ℝ) (ht : |t| ≤ 2) :
    2 * Real.cos (Real.arccos (t / 2)) = t := by
  obtain ⟨h1, h2⟩ := abs_le.mp ht
  rw [Real.cos_arccos (by linarith) (by linarith)]
  ring

end QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal
