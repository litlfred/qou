import QOU.Transcendental.MassTheory.FiveTwoExtendedClass.Point

/-!
# The value of the class of `5₂` does not depend on the logarithm

The transcription of the class of `5₂` to `ℂ` uses one logarithm `ℓ` of `ε`. Another logarithm is
`ℓ + 2πi n`. The value in `ℂ/π²ℤ` changes by `−6 π² n (3b − 2a)` with integers `a`, `b`, which is zero.

Archimedean step: T3 value_congr
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.MathlibExt

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ)

/-- **The value in `ℂ/π²ℤ` does not depend on the choice of `log ε`.** -/
theorem value_congr {ℓ ℓ' : ℂ} (hℓ : exp ℓ = φ ε) (hℓ' : exp ℓ' = φ ε) (hy : (φ ε ^ 3).im ≠ 0) :
    ringRogers (map (point h φ hℓ) (ordered h)) = ringRogers (map (point h φ hℓ') (ordered h)) := by
  have hz := tile_z h φ hℓ
  have hz' := tile_z h φ hℓ'
  have hc : φ ε ^ 3 ∈ notCut := mem_notCut_iff.2 (Or.inl hy)
  have l := isLift_flat (tile h φ hℓ)
  have l' := isLift_flat (tile h φ hℓ')
  have hf := exp_tile_f h φ hℓ
  rw [tile_z, tile_e, tile_f] at l l'
  rw [tile_z, tile_f] at hf
  have h0 : φ ε ^ 3 ≠ 0 := l.1
  have h1 : 1 - φ ε ^ 3 ≠ 0 := sub_ne_zero.2 (Ne.symm l.2.1)
  have he : exp (3 * ℓ) = φ ε ^ 3 := by rw [← hℓ, ← exp_nat_mul]; norm_num
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 (hℓ'.trans hℓ.symm)
  obtain ⟨a, ha⟩ := exp_eq_exp_iff_exists_int.1 ((exp_log h0).trans he.symm)
  obtain ⟨b, hb⟩ := exp_eq_exp_iff_exists_int.1 ((exp_log h1).trans hf.symm)
  rw [value_eq h φ hℓ hy, value_eq h φ hℓ' hy]
  congr 1
  simp only [flatRogers, tile_z, tile_e, tile_f]
  rw [rog_of_notCut l hc (exp_log h0), rog_of_notCut l' hc (exp_log h0), ← map_nsmul, ← map_nsmul]
  refine cls_eq (6 * n * (3 * b - 2 * a)) ?_
  rw [hn, ha, hb]
  push_cast
  simp only [nsmul_eq_mul]
  push_cast
  linear_combination (-6 * (n : ℂ) * (3 * b - 2 * a)) * pi_I_sq

end QOU.Archimedean.FiveTwoExtendedClass
