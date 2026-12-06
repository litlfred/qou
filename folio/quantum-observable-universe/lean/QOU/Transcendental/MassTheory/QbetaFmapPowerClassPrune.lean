import Mathlib.Tactic
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import QOU.Core.QbetaFmapPowerClassPrune

/-!
# QbetaFmapPowerClassPrune: the archimedean step

The algebraic part of this module lives in `QOU.Core.QbetaFmapPowerClassPrune` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `exp_isEigen` (kept with it, because their statements or proofs are analytic or use it: `pow_even_isZeta4Faithful_eq_zero`, `exp_pow_even_not_isZeta4Faithful`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 exp_isEigen
-/
namespace QOU.Mass.QbetaFmapPowerClassPrune

variable {X : Type*} {R : Type*} [CommRing R]

open QOU.Mass.ComplexVolumeZeta4Partner

/-- `Complex.exp` is a `zeta4Rot`-eigenfunction with eigenvalue `i` (repackaging
`exp_zeta4_eigen`). -/
theorem exp_isEigen : IsEigen zeta4Rot Complex.I Complex.exp := fun z => exp_zeta4_eigen z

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

/-- **The concrete refutation.** No **even** power (`m > 0`) of the ζ₄-faithful
carrier `exp` is itself ζ₄-faithful: if it were, `pow_even_isZeta4Faithful_eq_zero`
at `z = 0` would give `(exp 0)ᵐ = 1ᵐ = 1 = 0`, false. This is the Arm-2 pincer
applied to a genuine faithful carrier — the even-degree pure-power monomial
f-maps are excluded on the faithful arm (bean `5nx8` `IsZeta4Faithful`), no
anchor sweep, no c_k. -/
theorem exp_pow_even_not_isZeta4Faithful {m : ℕ} (hm : Even m) (_hm0 : 0 < m) :
    ¬ IsZeta4Faithful (fun z => (Complex.exp z) ^ m) := by
  intro hfaith
  have hzero : (Complex.exp 0) ^ m = 0 :=
    pow_even_isZeta4Faithful_eq_zero exp_isEigen hm hfaith 0
  rw [Complex.exp_zero, one_pow] at hzero
  exact one_ne_zero hzero

end QOU.Mass.QbetaFmapPowerClassPrune
