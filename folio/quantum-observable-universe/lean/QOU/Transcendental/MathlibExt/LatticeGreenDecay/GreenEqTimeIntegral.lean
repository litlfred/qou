import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeHeatRe
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.SwapTime
import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# The Green function is the time integral of the heat kernel

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 green_eq_time_integral
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Green function is the time integral of the heat kernel**, which converges in dimension at
least three. -/
theorem green_eq_time_integral (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) (v : ι → ℤ) :
    IntegrableOn (fun t => (latticeHeat S w t v).re) (Ioi 0) ∧
      LatticeGreen.green S w v = ∫ t in Ioi (0 : ℝ), (latticeHeat S w t v).re := by
  obtain ⟨hpos, hinv⟩ := LatticeGreen.ae_symbol_pos_and_integrable hι hw ha haS
  have hc : Continuous (LatticeGreen.symbol S w) := by unfold LatticeGreen.symbol; fun_prop
  simp only [latticeHeat_re]
  exact swap_time (by fun_prop) (fun x => (Complex.abs_re_le_norm _).trans
    (((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le)) hc hpos hinv

end LatticeGreenDecay
