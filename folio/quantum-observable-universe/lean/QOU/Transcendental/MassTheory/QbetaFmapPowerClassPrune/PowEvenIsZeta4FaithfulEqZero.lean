import QOU.Transcendental.MassTheory.QbetaFmapPowerClassPrune.ExpIsEigen

/-!
# `QbetaFmapPowerClassPrune`, step 2 of 3: `pow_even_isZeta4Faithful_eq_zero`

Split from `QOU.Transcendental.MassTheory.QbetaFmapPowerClassPrune` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QbetaFmapPowerClassPrune.lean`.

Archimedean step: T1 pow_even_isZeta4Faithful_eq_zero
-/

namespace QOU.Mass.QbetaFmapPowerClassPrune

variable {X : Type*} {R : Type*} [CommRing R]
open QOU.Mass.ComplexVolumeZeta4Partner
/-- **Even monomial powers of a ζ₄-faithful carrier vanish (over ℂ).** If `A` is
a `zeta4Rot`-eigenfunction with eigenvalue `i` and the even power `Aᵐ` is
`IsZeta4Faithful`, then `(A z)ᵐ = 0` for every `z`. (`4 ≠ 0` in ℂ upgrades the
generic `4·Aᵐ = 0`.) -/
theorem pow_even_isZeta4Faithful_eq_zero {A : ℂ → ℂ} (hA : IsEigen zeta4Rot Complex.I A)
    {m : ℕ} (hm : Even m) (hfaith : IsZeta4Faithful (fun z => (A z) ^ m)) (z : ℂ) :
    (A z) ^ m = 0 := by
  have hζ : (Complex.I) ^ 2 = -1 := Complex.I_sq
  obtain ⟨horbit, hsign⟩ := hfaith
  have h4 : (4 : ℂ) * (A z) ^ m = 0 :=
    pow_even_faithful_four_mul_zero hA hζ hm horbit hsign z
  have h4ne : (4 : ℂ) ≠ 0 := by norm_num
  exact (mul_eq_zero.mp h4).resolve_left h4ne

end QOU.Mass.QbetaFmapPowerClassPrune
