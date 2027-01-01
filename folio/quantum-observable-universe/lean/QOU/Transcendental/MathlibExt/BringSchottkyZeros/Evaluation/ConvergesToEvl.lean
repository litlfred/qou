import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.EvlEq

/-!
# Evaluation of convergent series: `convergesTo_evl`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `convergesTo_evl`
-/

set_option autoImplicit false
open Filter Topology PowerSeries

namespace MathlibExt.BringSchottkyZeros

/-- **The value of a series at a point of the disc is a pair of located cuts**: its partial sums
converge to it. -/
theorem convergesTo_evl {z : ℂ} (hz : ‖z‖ < 1) (f : convS) :
    QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Finset.range N, ((coeff n f.1 : ℤ) : ℂ) * z ^ n).re) (evl z hz f).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun N : ℕ =>
        (∑ n ∈ Finset.range N, ((coeff n f.1 : ℤ) : ℂ) * z ^ n).im) (evl z hz f).im := by
  obtain ⟨f, F, h⟩ := f
  rw [evl_eq hz h]
  have h1 := (h z hz).tendsto_sum_nat
  constructor <;> refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_ <;>
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h1 ε hε <;>
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩ <;> rw [dist_eq_norm]
  · rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
  · rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _

end MathlibExt.BringSchottkyZeros
