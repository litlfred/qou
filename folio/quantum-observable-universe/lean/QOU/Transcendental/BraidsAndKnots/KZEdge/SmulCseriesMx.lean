import QOU.Transcendental.BraidsAndKnots.KZEdge.NormMtLe

/-!
# `KZEdge`, step 4 of 13: `smul_cseries_Mx`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 smul_cseries_Mx
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- `ε Ω_ε` as a power series in `ε`: its coefficients are `E, M₁(s), M₂(s), …`. -/
theorem smul_cseries_Mx (E A B : R) {s ε : ℂ} (hs : s ∈ U) (hε : ‖ε‖ < 9 / 10) (hε0 : ε ≠ 0) :
    ε⁻¹ • cseries (Mx E (Mt A B) s) ε = Ωe E A B s ε := by
  have h1 : ‖ε‖ < 1 := by linarith
  have h2 : ‖ε * (1 - s)‖ < 1 := by
    rw [norm_mul]
    nlinarith [norm_one_sub_le hs, norm_nonneg ε, norm_nonneg (1 - s)]
  have hA := (hasSum_geometric_of_norm_lt_one h1).smul_const (-A)
  have hB := (hasSum_geometric_of_norm_lt_one h2).smul_const B
  have hE := hasSum_single (f := fun k : ℕ => (Pi.single 0 (E + A - B) : ℕ → R) k) 0
    (fun k hk => by simp [hk])
  have hsum := (hA.add hB).add hE
  have hcs : cseries (Mx E (Mt A B) s) ε =
      ((1 - ε)⁻¹ • (-A) + (1 - ε * (1 - s))⁻¹ • B) + E + A - B := by
    unfold cseries
    rw [show ((1 - ε)⁻¹ • (-A) + (1 - ε * (1 - s))⁻¹ • B) + E + A - B =
      ((1 - ε)⁻¹ • (-A) + (1 - ε * (1 - s))⁻¹ • B) + (Pi.single 0 (E + A - B) : ℕ → R) 0 by
        simp; abel]
    refine (HasSum.tsum_eq ?_)
    convert hsum using 1
    funext k
    rcases k with _ | k
    · simp [Mx]
    · simp [Mx, Mt, mul_pow, mul_smul]
  rw [hcs]
  have hd1 : (1 : ℂ) - ε ≠ 0 := by
    intro h
    have : ε = 1 := (sub_eq_zero.mp h).symm
    rw [this] at h1; simp at h1
  have hd2 : (1 : ℂ) - ε * (1 - s) ≠ 0 := by
    intro h
    have : ε * (1 - s) = 1 := (sub_eq_zero.mp h).symm
    rw [this] at h2; simp at h2
  have hd3 : ε - 1 ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.mpr hd1
  unfold Ωe
  rw [show (1 - s) / (1 - ε * (1 - s)) = (1 - s) * (1 - ε * (1 - s))⁻¹ by rw [div_eq_mul_inv]]
  match_scalars <;> field_simp <;> ring

end QOU.KZ.KZEdge
