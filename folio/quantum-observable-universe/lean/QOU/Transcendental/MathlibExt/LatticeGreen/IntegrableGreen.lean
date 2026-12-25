import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos

/-!
# The Green function is an absolutely convergent integral

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 integrable_green
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The integrand of the Green function is integrable. -/
theorem integrable_green (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) (v : ι → ℤ) :
    MeasureTheory.Integrable fun x : UnitAddTorus ι => (mFourier v x).re * (symbol S w x)⁻¹ := by
  refine (ae_symbol_pos_and_integrable hι hw ha haS).2.bdd_mul (c := 1)
    (Continuous.aestronglyMeasurable (by fun_prop)) (MeasureTheory.ae_of_all _ fun x => ?_)
  exact (Complex.abs_re_le_norm _).trans (((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le)

end LatticeGreen
