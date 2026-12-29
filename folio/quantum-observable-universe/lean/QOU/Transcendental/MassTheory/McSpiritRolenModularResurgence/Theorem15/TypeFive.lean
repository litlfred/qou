import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.TypeFour

/-!
# McSpirit–Rolen, Theorem 1.5: `type_five`

A step of `Theorem15`.

Archimedean step: T2 type_five
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Type 5.** Periodic functions of Maass waveforms with `s = ½` on `SL₂(ℤ)`; there are none
(erratum (b)). -/
theorem type_five (U : MaassWaveformHalf) : IsHolQMF U.periodic 1 Set.univ (fun _ => 1) ∧
    ∀ γ : SL2Z, γ.c ≠ 0 → ObstructionIsBorelSum U.periodic 1 (fun _ => 1) γ := by
  obtain ⟨n, hn, hA⟩ := U.nontrivial
  exact absurd (U.coeff_eq_zero hn) hA

end QOU.MassTheory.McSpiritRolenModularResurgence
