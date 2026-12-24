import QOU.Transcendental.MassTheory.QbetaFmapPowerClassPrune.PowEvenIsZeta4FaithfulEqZero

/-!
# QbetaFmapPowerClassPrune: the archimedean step

The algebraic part of this module lives in `QOU.Core.QbetaFmapPowerClassPrune` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `exp_isEigen` (kept with it, because their statements or proofs are analytic or use it: `pow_even_isZeta4Faithful_eq_zero`, `exp_pow_even_not_isZeta4Faithful`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `QbetaFmapPowerClassPrune/`, one
archimedean step each (issue #12834).

Archimedean step: T3 exp_pow_even_not_isZeta4Faithful
-/

namespace QOU.Mass.QbetaFmapPowerClassPrune

variable {X : Type*} {R : Type*} [CommRing R]
open QOU.Mass.ComplexVolumeZeta4Partner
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
