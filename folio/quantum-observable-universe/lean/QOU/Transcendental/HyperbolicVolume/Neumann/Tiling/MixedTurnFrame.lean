import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.LogDerivPointFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.LogDerivTurnFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.TurnFrameEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField

/-!
# The 2-form between the linear frames at two ideal points

For the ideal points `∞` and `0` the 2-form `tr(β⁻¹dβ ∧ v⁻¹dv)` of `density_mul_inv` is `tan φ dφ ∧ (d log r + 2 i dθ)`, in the coordinates
`(x + i y, t) = r (sin φ · e^{iθ}, cos φ)`. This module gives it in the coordinates `(x, y, t)`. Both linear frames have density `0`, so in an
ideal triangulation the Chern–Simons form is carried by these 2-forms on the faces.

Archimedean step: T3 mixedField_turnFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Core.UnitSphereInversion QOU.Core.SlTwoForm

/-- **The 2-form between the linear frames at `∞` and at `0`.** -/
theorem mixedField_turnFrame {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    mixedField pointFrame turnFrame p = fun i => ((p 2 * nsq p : ℝ) : ℂ)⁻¹ *
      ![p 1 + 2 * Complex.I * p 0, -p 0 + 2 * Complex.I * p 1, 2 * Complex.I * p 2] i := by
  have ht : (0 : ℝ) < p 2 := hp
  have hN : 0 < nsq p := nsq_pos_of_mem (x := p) ht
  have h1 := logDeriv_pointFrame hp
  have h2 := logDeriv_turnFrame (v := turnFrame) hN (Filter.eventually_of_mem
    ((isOpen_lt continuous_const (continuous_apply 2)).mem_nhds hp) fun q hq => turnFrame_entries hq)
  have hc : (p 2 : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have hn : ((nsq p : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  funext i
  fin_cases i <;> simp [mixedField, mixed, tr, h1, h2] <;> field_simp <;> ring_nf
  linear_combination -(p 1 : ℂ) * Complex.I_sq

end QOU.HyperbolicVolume.Neumann
