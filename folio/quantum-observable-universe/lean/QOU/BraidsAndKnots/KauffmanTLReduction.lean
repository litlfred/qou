import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A braiding inside the Temperley–Lieb span is Kauffman's, hence Hecke

Let `e` be a cup-cap idempotent up to the loop value `δ` (`e * e = δ • e`), and let the braiding of
two strands be `β = a • 1 + b • e`. On three strands with `e₁ e₂ e₁ = e₁` and `e₂ e₁ e₂ = e₂`, the
braid relation holds exactly up to `b (a² + a b δ + b²) (e₁ − e₂)` (`braid_defect`), and `β` always
satisfies the quadratic relation with roots `a` and `a + b δ` (`quadratic`). The scalar lemma
`hecke_normalisation` then reads off, division-free, that once `a² + a b δ + b² = 0` and the
rescaled eigenvalues are `q` and `-q⁻¹`, the loop value is `q + q⁻¹`, the second eigenvalue is
`-q⁻¹`, and the rescaled curl is `q²`, so the Markov parameter `z` with `z (q + q⁻¹) = q²` is
`q³/(q² + 1)`.

Literature: Kauffman, *State models and the Jones polynomial* (1987); Kassel, *Quantum Groups*
(1995) Ch. XII. Audit: `docs/audits/2026-12-27-wenzl-bridge-applicability-tl-fullness.md`.
-/

namespace QOU.BraidsAndKnots.KauffmanTLReduction

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The braid-relation defect of `β = a • 1 + b • e` on three strands. -/
theorem braid_defect (a b δ : R) (e₁ e₂ : A)
    (h₁ : e₁ * e₁ = δ • e₁) (h₂ : e₂ * e₂ = δ • e₂)
    (h₁₂₁ : e₁ * e₂ * e₁ = e₁) (h₂₁₂ : e₂ * e₁ * e₂ = e₂) :
    (a • 1 + b • e₁) * (a • 1 + b • e₂) * (a • 1 + b • e₁)
      - (a • 1 + b • e₂) * (a • 1 + b • e₁) * (a • 1 + b • e₂)
      = (b * (a ^ 2 + a * b * δ + b ^ 2)) • (e₁ - e₂) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    mul_assoc] at *
  rw [show e₁ * (e₂ * e₁) = e₁ from h₁₂₁, show e₂ * (e₁ * e₂) = e₂ from h₂₁₂, h₁, h₂]
  simp only [smul_smul]
  module

/-- `β = a • 1 + b • e` satisfies the quadratic relation with roots `a` and `a + b δ`. -/
theorem quadratic (a b δ : R) (e : A) (h : e * e = δ • e) :
    (a • 1 + b • e - a • 1) * (a • 1 + b • e - (a + b * δ) • 1) = 0 := by
  simp only [add_sub_cancel_left, mul_sub, mul_add, smul_mul_assoc,
    mul_smul_comm, smul_smul, mul_one, h, add_smul]
  module

/-- The scalar half: on the Kauffman curve `a² + a b δ + b² = 0`, normalised so that `c a = q`
and `b q = -a` (eigenvalue ratio `-q⁻²`), the loop value is `q + q⁻¹`, the rescaled second
eigenvalue is `-q⁻¹`, and the rescaled curl `c (a δ + b)` is `q²`. -/
theorem hecke_normalisation (a b c δ q qi : R) (hq : q * qi = 1) (ha : IsUnit a)
    (hK : a ^ 2 + a * b * δ + b ^ 2 = 0) (hb : b * q = -a) (hc : c * a = q) :
    δ = q + qi ∧ c * (a + b * δ) = -qi ∧ c * (a * δ + b) = q ^ 2 := by
  obtain ⟨u, rfl⟩ := ha
  have hb' : b = -(u : R) * qi := by
    have := congrArg (· * qi) hb
    simp only [mul_assoc, hq, mul_one] at this
    exact this
  have hδ : δ = q + qi := by
    subst hb'
    have h2 : (u : R) ^ 2 * (1 - qi * δ + qi ^ 2) = 0 := by linear_combination hK
    have hu2 : IsUnit ((u : R) ^ 2) := (Units.isUnit u).pow 2
    have h3 : 1 - qi * δ + qi ^ 2 = 0 := hu2.mul_right_eq_zero.mp h2
    linear_combination (-q) * h3 - (δ - qi) * hq
  refine ⟨hδ, ?_, ?_⟩
  · subst hb' hδ
    linear_combination (1 - q * qi - qi ^ 2) * hc - (q + qi) * hq
  · subst hb' hδ
    linear_combination q * hc
end QOU.BraidsAndKnots.KauffmanTLReduction
