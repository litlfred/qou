import QOU.Transcendental.BraidsAndKnots.KZComplex.HasDerivAtCsolution
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 6 of 11: `cseries_kzM0`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cseries_kzM0
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


section KZ

/-- `M(z) = A − (z/(1−z)) B` for the KZ coefficients, `‖z‖ < 1`. -/
theorem cseries_kzM0 (A B : R) {z : ℂ} (hz : ‖z‖ < 1) :
    cseries (kzM0 A B) z = A - (z / (1 - z)) • B := by
  have hs := (summable_norm_cseries (boundedOn_kzM0 A B) hz).of_norm
  unfold cseries
  rw [hs.tsum_eq_zero_add]
  have hg : HasSum (fun k : ℕ => z ^ (k + 1)) (z / (1 - z)) := by
    have := (hasSum_geometric_of_norm_lt_one hz).mul_left z
    simpa [pow_succ', div_eq_mul_inv] using this
  have : ∑' k : ℕ, z ^ (k + 1) • kzM0 A B (k + 1) = -((z / (1 - z)) • B) := by
    simp only [kzM0, smul_neg]
    rw [tsum_neg, (hg.smul_const B).tsum_eq]
  rw [this]; simp [kzM0, sub_eq_add_neg]

/-- The complex KZ coefficient `Ω(z) = z⁻¹ A + (z − 1)⁻¹ B`. -/
noncomputable def kzΩ (A B : R) (z : ℂ) : R := z⁻¹ • A + (z - 1)⁻¹ • B

/-- `G` solves `G' = Ω G` (complex derivative) at every point of `U`. -/
def IsKZSolOn (A B : R) (G : ℂ → R) (U : Set ℂ) : Prop :=
  ∀ z ∈ U, HasDerivAt G (kzΩ A B z * G z) z

/-- The solution normalised at `0`: `G₀(z) = H₀(z) z^A`. -/
noncomputable def G₀ (A : R) (H : ℕ → R) (z : ℂ) : R := cseries H z * cpowA A z

/-- The solution normalised at `1`: `G₁(z) = H₁(1 − z) (1 − z)^B`. -/
noncomputable def G₁ (B : R) (H : ℕ → R) (z : ℂ) : R := cseries H (1 - z) * cpowA B (1 - z)

/-- Domain of `G₀`: the unit disc minus `(−1, 0]`. -/
def D₀ : Set ℂ := {z | ‖z‖ < 1} ∩ Complex.slitPlane

/-- Domain of `G₁`: the unit disc about `1` minus `[1, 2)`. -/
def D₁ : Set ℂ := {z | ‖1 - z‖ < 1} ∩ {z | 1 - z ∈ Complex.slitPlane}


end KZ
end QOU.KZ.KZComplex
