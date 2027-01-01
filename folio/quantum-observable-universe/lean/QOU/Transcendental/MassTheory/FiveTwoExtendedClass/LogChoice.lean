import QOU.Transcendental.MassTheory.FiveTwoExtendedClass.Value

/-!
# The value of the class of `5₂` does not depend on the logarithm

The transcription of the class of `5₂` to `ℂ` uses one logarithm `ℓ` of `ε`. Another logarithm is
`ℓ + 2πi n`. The value in `ℂ/π²ℤ` changes by `−6 π² n (3b − 2a)` with integers `a`, `b`, which is zero.

Archimedean step: T3 value_congr
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass
  QOU.MathlibExt

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ)

/-- **The value in `ℂ/π²ℤ` does not depend on the choice of `log ε`.** -/
theorem value_congr {ℓ ℓ' : ℂ} (hℓ : exp ℓ = φ ε) (hℓ' : exp ℓ' = φ ε) (hy : (φ ε ^ 3).im ≠ 0) :
    ringRogers (map (complexPoint h φ hℓ) (ordered h)) =
      ringRogers (map (complexPoint h φ hℓ') (ordered h)) := by
  have hc : φ ε ^ 3 ∈ notCut := mem_notCut_iff.2 (Or.inl hy)
  have tz : ∀ {ℓ : ℂ} (hℓ : exp ℓ = φ ε), (complexTile h φ hℓ).z = φ ε ^ 3 := fun _ => tile_z h _ φ _
  have te : ∀ {ℓ : ℂ} (hℓ : exp ℓ = φ ε), (complexTile h φ hℓ).e = (3 : ℤ) • ℓ := fun _ => rfl
  have tf : ∀ {ℓ : ℂ} (hℓ : exp ℓ = φ ε), (complexTile h φ hℓ).f = (2 : ℤ) • ℓ := fun _ => rfl
  have l := isLift_flat (complexTile h φ hℓ)
  have l' := isLift_flat (complexTile h φ hℓ')
  rw [tz, te, tf] at l l'
  have h0 : φ ε ^ 3 ≠ 0 := l.1
  have h1 : 1 - φ ε ^ 3 ≠ 0 := sub_ne_zero.2 (Ne.symm l.2.1)
  have he : exp (3 * ℓ) = φ ε ^ 3 := by rw [← hℓ, ← exp_nat_mul]; norm_num
  have hf : exp (2 * ℓ) = 1 - φ ε ^ 3 := by rw [← map_eq h φ, ← hℓ, ← exp_nat_mul]; norm_num
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 (hℓ'.trans hℓ.symm)
  obtain ⟨a, ha⟩ := exp_eq_exp_iff_exists_int.1 ((exp_log h0).trans he.symm)
  obtain ⟨b, hb⟩ := exp_eq_exp_iff_exists_int.1 ((exp_log h1).trans hf.symm)
  rw [value_eq h φ hℓ hy, value_eq h φ hℓ' hy]
  congr 1
  simp only [flatRogers, tz, te, tf]
  rw [rog_of_notCut l hc (exp_log h0), rog_of_notCut l' hc (exp_log h0), ← map_nsmul, ← map_nsmul]
  refine cls_eq (6 * n * (3 * b - 2 * a)) ?_
  rw [hn, ha, hb]
  simp only [nsmul_eq_mul, zsmul_eq_mul]
  push_cast
  linear_combination (-6 * (n : ℂ) * (3 * b - 2 * a)) * pi_I_sq

end QOU.Archimedean.FiveTwoExtendedClass
