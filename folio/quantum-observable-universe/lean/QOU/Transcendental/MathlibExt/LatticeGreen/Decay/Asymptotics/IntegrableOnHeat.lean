import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.AbsHeatLeZero

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integrableOn_heat`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- In dimension at least three the heat kernel is integrable in time. -/
theorem integrableOn_heat [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    IntegrableOn (fun t => W.heat t x) (Ioi 0) := by
  have hd' : (3 : ℝ) ≤ Fintype.card ι := by exact_mod_cast hd
  obtain ⟨C, hC, h⟩ := W.heat_zero_le
  have h1 : IntegrableOn (fun t => W.heat t x) (Ioc 0 1) :=
    ((W.continuous_heat x).continuousOn.integrableOn_compact isCompact_Icc).mono_set
      Ioc_subset_Icc_self
  have h2 : IntegrableOn (fun t => W.heat t x) (Ioi 1) := by
    refine Integrable.mono' ((integrableOn_Ioi_rpow_of_lt
      (a := -((Fintype.card ι : ℝ) / 2)) (by linarith) one_pos).const_mul C)
      (W.continuous_heat x).aestronglyMeasurable
      ((ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun t ht => ?_))
    have ht0 : 0 < t := one_pos.trans ht
    refine (W.abs_heat_le_zero x).trans ((h t ht0).trans (le_of_eq ?_))
    rw [sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (inv_nonneg.2 ht0.le), inv_rpow ht0.le,
      ← rpow_neg ht0.le]
    congr 2; ring
  rw [← Ioc_union_Ioi_eq_Ioi (zero_le_one (α := ℝ))]
  exact h1.union h2

end Walk

end LatticeWalk.Decay
