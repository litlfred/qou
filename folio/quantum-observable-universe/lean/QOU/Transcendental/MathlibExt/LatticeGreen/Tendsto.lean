import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.RiemannLebesgue

/-!
# The Green function vanishes at infinity

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 tendsto_green
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Green function vanishes at infinity.** -/
theorem tendsto_green (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) : Tendsto (green S w) cofinite (𝓝 0) := by
  have hint : Integrable fun x : UnitAddTorus ι => (((symbol S w x)⁻¹ : ℝ) : ℂ) :=
    (ae_symbol_pos_and_integrable hι hw ha haS).2.ofReal
  have h := (Complex.continuous_re.tendsto 0).comp (tendsto_integral_mFourier_mul hint)
  refine h.congr fun v => ?_
  have := integral_re (integrable_mFourier_mul v hint)
  simp only [RCLike.re_eq_complex_re, Complex.re_mul_ofReal] at this
  rw [Function.comp, ← this, green]

end LatticeGreen
